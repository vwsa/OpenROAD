# SPDX-License-Identifier: BSD-3-Clause
# Copyright (c) 2026, The OpenROAD Authors

source "helpers.tcl"

read_lef check_ip_pin_accessibility.lef

foreach master { blocked_top blocked_bottom accessible_pins } {
  set failed [catch { check_ip -master $master }]
  puts "check_ip $master: [expr { $failed ? "FAIL" : "PASS" }]"
}
