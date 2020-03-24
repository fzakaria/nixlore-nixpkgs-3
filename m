From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.09] switchboard Sound Settings crashes on open
Date: Tue, 24 Mar 2020 10:23:23 +0000
Message-ID: <79537.c603154258@nixpkgs.nixlore.dev>
In-Reply-To: <79537@nixpkgs.nixlore.dev>
References: <79537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79537#issuecomment-603154258
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar @worldofpeace
```
#0  0x00007f1c2fc804d1 in sound_pulse_audio_manager_sink_info_callback.isra ()
   from /nix/store/7zpvpbgi86f83hx3q2w8x803bllzr3m2-switchboard-2.3.6-with-plugs/lib/switchboard/system/libsound.so
#1  0x00007f1c2fc37f40 in context_get_sink_info_callback ()
   from /nix/store/v9cav3xdvzfpfkcgdjwki06s6774h3ah-pulseaudio-12.2/lib/libpulse.so.0
#2  0x00007f1c2fbcfb51 in run_action ()
   from /nix/store/v9cav3xdvzfpfkcgdjwki06s6774h3ah-pulseaudio-12.2/lib/pulseaudio/libpulsecommon-12.2.so
#3  0x00007f1c2fbcfec8 in pa_pdispatch_run ()
   from /nix/store/v9cav3xdvzfpfkcgdjwki06s6774h3ah-pulseaudio-12.2/lib/pulseaudio/libpulsecommon-12.2.so
#4  0x00007f1c2fc2ccae in pstream_packet_callback ()
   from /nix/store/v9cav3xdvzfpfkcgdjwki06s6774h3ah-pulseaudio-12.2/lib/libpulse.so.0
#5  0x00007f1c2fbd27bd in do_read ()
   from /nix/store/v9cav3xdvzfpfkcgdjwki06s6774h3ah-pulseaudio-12.2/lib/pulseaudio/libpulsecommon-12.2.so
#6  0x00007f1c2fbd557b in do_pstream_read_write ()
   from /nix/store/v9cav3xdvzfpfkcgdjwki06s6774h3ah-pulseaudio-12.2/lib/pulseaudio/libpulsecommon-12.2.so
#7  0x00007f1c2fbd5919 in srb_callback ()
   from /nix/store/v9cav3xdvzfpfkcgdjwki06s6774h3ah-pulseaudio-12.2/lib/pulseaudio/libpulsecommon-12.2.so
#8  0x00007f1c2fbd616a in srbchannel_rwloop ()
   from /nix/store/v9cav3xdvzfpfkcgdjwki06s6774h3ah-pulseaudio-12.2/lib/pulseaudio/libpulsecommon-12.2.so
#9  0x00007f1c340043d6 in dispatch_func ()
   from /nix/store/v9cav3xdvzfpfkcgdjwki06s6774h3ah-pulseaudio-12.2/lib/libpulse-mainloop-glib.so.0
#10 0x00007f1c5935b70e in g_main_context_dispatch ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libglib-2.0.so.0
#11 0x00007f1c5935b9a8 in g_main_context_iterate.isra ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libglib-2.0.so.0
#12 0x00007f1c5935bca2 in g_main_loop_run ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libglib-2.0.so.0
#13 0x00007f1c58af1095 in gtk_main ()
   from /nix/store/v1172q7ilr3d5fjxkfn5vk8gn1kv6pz9-gtk+3-3.24.10/lib/libgtk-3.so.0
#14 0x000000000040ab73 in switchboard_switchboard_app_real_activate ()
#15 0x00007f1c59102d5d in g_closure_invoke ()
--Type <RET> for more, q to quit, c to continue without paging--
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libgobject-2.0.so.0
#16 0x00007f1c5911537d in signal_emit_unlocked_R ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libgobject-2.0.so.0
#17 0x00007f1c5911ea5e in g_signal_emit_valist ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libgobject-2.0.so.0
#18 0x00007f1c5911f11f in g_signal_emit ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libgobject-2.0.so.0
#19 0x00000000004095d5 in switchboard_switchboard_app_real_open ()
#20 0x00007f1c5847bff0 in ffi_call_unix64 ()
   from /nix/store/13k46bsrkqczmy5vxsqbvvs58jkmha9z-libffi-3.2.1/lib/../lib64/libffi.so.6
#21 0x00007f1c5847b77a in ffi_call ()
   from /nix/store/13k46bsrkqczmy5vxsqbvvs58jkmha9z-libffi-3.2.1/lib/../lib64/libffi.so.6
#22 0x00007f1c591039e6 in g_cclosure_marshal_generic_va ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libgobject-2.0.so.0
#23 0x00007f1c59102f96 in _g_closure_invoke_va ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libgobject-2.0.so.0
#24 0x00007f1c5911eb2d in g_signal_emit_valist ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libgobject-2.0.so.0
#25 0x00007f1c5911f11f in g_signal_emit ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libgobject-2.0.so.0
#26 0x00007f1c5921a2d6 in g_application_real_local_command_line ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libgio-2.0.so.0
#27 0x00007f1c5921a5ab in g_application_run ()
   from /nix/store/dkh5ivqcsaspx76l8dwrnxihjdw0w355-glib-2.60.7/lib/libgio-2.0.so.0
#28 0x000000000040ae94 in switchboard_main ()
#29 0x00007f1c585e4b8e in __libc_start_main ()
   from /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libc.so.6
#30 0x0000000000407f3a in _start ()
```
