From: "LANopop" <LANopop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Thu, 09 Mar 2023 07:43:38 +0000
Message-ID: <36392.c1461490967@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1461490967
X-GitHub-Login: LANopop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if related, but saw some new errors popping up when connecting usb c stuff
```
[Do Mär  9 18:43:09 2023] i915 0000:00:02.0: [drm] *ERROR* Failed to get ACT after 3000ms, last status: 00

[Do Mär  9 18:43:25 2023] i915 0000:00:02.0: [drm] *ERROR* [ENCODER:271:DDI TC2/PHY TC2][DPRX] Failed to enable link training
[Do Mär  9 18:43:26 2023] i915 0000:00:02.0: [drm] *ERROR* failed to allocate vcpi
[Do Mär  9 18:43:34 2023] i915 0000:00:02.0: [drm] *ERROR* [ENCODER:271:DDI TC2/PHY TC2][DPRX] Failed to enable link training
[Do Mär  9 18:43:35 2023] i915 0000:00:02.0: [drm] *ERROR* failed to allocate vcpi

================================================================================
[Do Mär  9 18:44:07 2023] UBSAN: invalid-load in /build/linux-hwe-5.19-BHK0qz/linux-hwe-5.19-5.19.0/drivers/gpu/drm/display/drm_dp_mst_topology.c:2423:10
[Do Mär  9 18:44:07 2023] load of value 33 is not a valid value for type '_Bool'
[Do Mär  9 18:44:07 2023] CPU: 3 PID: 44985 Comm: kworker/3:0 Tainted: P           OE     5.19.0-35-generic #36~22.04.1-Ubuntu
[Do Mär  9 18:44:07 2023] Hardware name: Dell Inc. XPS 15 9520/xxxxxx, BIOS 1.10.0 12/14/2022
[Do Mär  9 18:44:07 2023] Workqueue: events_long drm_dp_mst_link_probe_work [drm_display_helper]
[Do Mär  9 18:44:07 2023] Call Trace:
[Do Mär  9 18:44:07 2023]  <TASK>
[Do Mär  9 18:44:07 2023]  show_stack+0x52/0x69
[Do Mär  9 18:44:07 2023]  dump_stack_lvl+0x49/0x6d
[Do Mär  9 18:44:07 2023]  dump_stack+0x10/0x18
[Do Mär  9 18:44:07 2023]  ubsan_epilogue+0x9/0x43
[Do Mär  9 18:44:07 2023]  __ubsan_handle_load_invalid_value.cold+0x44/0x49
[Do Mär  9 18:44:07 2023]  ? drm_dp_mst_add_port+0xd1/0x110 [drm_display_helper]
[Do Mär  9 18:44:07 2023]  drm_dp_mst_handle_link_address_port.cold+0x283/0x32d [drm_display_helper]
[Do Mär  9 18:44:07 2023]  drm_dp_send_link_address+0x261/0x460 [drm_display_helper]
[Do Mär  9 18:44:07 2023]  drm_dp_check_and_send_link_address+0xe3/0x110 [drm_display_helper]
[Do Mär  9 18:44:07 2023]  drm_dp_mst_link_probe_work+0x131/0x1a0 [drm_display_helper]
[Do Mär  9 18:44:07 2023]  process_one_work+0x21c/0x400
[Do Mär  9 18:44:07 2023]  worker_thread+0x50/0x3f0
[Do Mär  9 18:44:07 2023]  ? rescuer_thread+0x3a0/0x3a0
[Do Mär  9 18:44:07 2023]  kthread+0xeb/0x120
[Do Mär  9 18:44:07 2023]  ? kthread_complete_and_exit+0x20/0x20
[Do Mär  9 18:44:07 2023]  ret_from_fork+0x1f/0x30
[Do Mär  9 18:44:07 2023]  </TASK>
[Do Mär  9 18:44:07 2023] ================================================================================

[Do Mär  9 18:44:35 2023] ================================================================================
[Do Mär  9 18:44:35 2023] UBSAN: shift-out-of-bounds in /build/linux-hwe-5.19-BHK0qz/linux-hwe-5.19-5.19.0/drivers/gpu/drm/display/drm_dp_mst_topology.c:3014:19
[Do Mär  9 18:44:35 2023] shift exponent 117 is too large for 64-bit type 'long unsigned int'
[Do Mär  9 18:44:35 2023] CPU: 3 PID: 44985 Comm: kworker/3:0 Tainted: P           OE     5.19.0-35-generic #36~22.04.1-Ubuntu
[Do Mär  9 18:44:35 2023] Hardware name: Dell Inc. XPS 15 9520/xxxxxx, BIOS 1.10.0 12/14/2022
[Do Mär  9 18:44:35 2023] Workqueue: events_long drm_dp_mst_link_probe_work [drm_display_helper]
[Do Mär  9 18:44:35 2023] Call Trace:
[Do Mär  9 18:44:35 2023]  <TASK>
[Do Mär  9 18:44:35 2023]  show_stack+0x52/0x69
[Do Mär  9 18:44:35 2023]  dump_stack_lvl+0x49/0x6d
[Do Mär  9 18:44:35 2023]  dump_stack+0x10/0x18
[Do Mär  9 18:44:35 2023]  ubsan_epilogue+0x9/0x43
[Do Mär  9 18:44:35 2023]  __ubsan_handle_shift_out_of_bounds.cold+0x61/0xef
[Do Mär  9 18:44:35 2023]  ? drm_dp_mst_topology_put_port+0x3d/0xb0 [drm_display_helper]
[Do Mär  9 18:44:35 2023]  ? drm_dp_mst_handle_link_address_port+0x2e4/0x5c0 [drm_display_helper]
[Do Mär  9 18:44:35 2023]  drm_dp_send_link_address.cold+0x175/0x1f8 [drm_display_helper]
[Do Mär  9 18:44:35 2023]  drm_dp_check_and_send_link_address+0xe3/0x110 [drm_display_helper]
[Do Mär  9 18:44:35 2023]  drm_dp_mst_link_probe_work+0x131/0x1a0 [drm_display_helper]
[Do Mär  9 18:44:35 2023]  process_one_work+0x21c/0x400
[Do Mär  9 18:44:35 2023]  worker_thread+0x50/0x3f0
[Do Mär  9 18:44:35 2023]  ? rescuer_thread+0x3a0/0x3a0
[Do Mär  9 18:44:35 2023]  kthread+0xeb/0x120
[Do Mär  9 18:44:35 2023]  ? kthread_complete_and_exit+0x20/0x20
[Do Mär  9 18:44:35 2023]  ret_from_fork+0x1f/0x30
[Do Mär  9 18:44:35 2023]  </TASK>
[Do Mär  9 18:44:35 2023] ================================================================================
```
