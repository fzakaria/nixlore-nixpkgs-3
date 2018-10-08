From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarts of accountservice crashes gnome3
Date: Mon, 08 Oct 2018 16:07:51 +0000
Message-ID: <47475.c427891626@nixpkgs.nixlore.dev>
In-Reply-To: <47475@nixpkgs.nixlore.dev>
References: <47475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47475#issuecomment-427891626
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also breaking my ui whenever I try activate a configuration.

Stack trace of `gdm`, with `glib` and `accountsservice` compiled with `-O0 -g`.
```
#0  0x00007fe0f8431c99 in g_str_hash (v=0x0) at ghash.c:1894
#1  0x00007fe0f842fef1 in g_hash_table_lookup_node (hash_table=0xa220c0, key=0x0, hash_return=0x7ffcfe4c6d10) at ghash.c:379
#2  0x00007fe0f8430fd8 in g_hash_table_lookup (hash_table=0xa220c0, key=0x0) at ghash.c:1153
#3  0x00007fe0fa0889ba in update_user (manager=0xa109e0, user=0xa1d780) at act-user-manager.c:886
#4  0x00007fe0fa088027 in on_user_changed (user=0xa1d780, manager=0xa109e0) at act-user-manager.c:656
#5  0x00007fe0f8941643 in g_cclosure_marshal_VOID__VOID (closure=0xa365a0, return_value=0x0, n_param_values=1, 
    param_values=0x7ffcfe4c6fd0, invocation_hint=0x7ffcfe4c6f80, marshal_data=0x0) at gmarshal.c:875
#6  0x00007fe0f893e124 in g_closure_invoke (closure=0xa365a0, return_value=0x0, n_param_values=1, param_values=0x7ffcfe4c6fd0, 
    invocation_hint=0x7ffcfe4c6f80) at gclosure.c:804
#7  0x00007fe0f895bba6 in signal_emit_unlocked_R (node=0x7fe0e000a310, detail=0, instance=0xa1d780, emission_return=0x0, 
    instance_and_params=0x7ffcfe4c6fd0) at gsignal.c:3635
#8  0x00007fe0f895ae0e in g_signal_emit_valist (instance=0xa1d780, signal_id=52, detail=0, var_args=0x7ffcfe4c7240)
    at gsignal.c:3391
#9  0x00007fe0f895b3ab in g_signal_emit (instance=0xa1d780, signal_id=52, detail=0) at gsignal.c:3447
#10 0x00007fe0fa08506e in on_accounts_proxy_changed (user=0xa1d780) at act-user.c:1097
#11 0x00007fe0f8729a3e in ffi_call_unix64 ()
   from /nix/store/6z0spj65xwl2wf7dbn0fd8jxcka3yx3h-libffi-3.2.1/lib/../lib64/libffi.so.6
#12 0x00007fe0f8728a03 in ffi_call () from /nix/store/6z0spj65xwl2wf7dbn0fd8jxcka3yx3h-libffi-3.2.1/lib/../lib64/libffi.so.6
#13 0x00007fe0f893f945 in g_cclosure_marshal_generic (closure=0xa348c0, return_gvalue=0x0, n_param_values=1, 
    param_values=0xa33fd0, invocation_hint=0x7ffcfe4c7720, marshal_data=0x0) at gclosure.c:1490
#14 0x00007fe0f893e124 in g_closure_invoke (closure=0xa348c0, return_value=0x0, n_param_values=1, param_values=0xa33fd0, 
    invocation_hint=0x7ffcfe4c7720) at gclosure.c:804
#15 0x00007fe0f895bba6 in signal_emit_unlocked_R (node=0xa241e0, detail=0, instance=0xa28130, emission_return=0x0, 
    instance_and_params=0xa33fd0) at gsignal.c:3635
#16 0x00007fe0f8959ab2 in g_signal_emitv (instance_and_params=0xa33fd0, signal_id=70, detail=0, return_value=0x0)
    at gsignal.c:3129
#17 0x00007fe0fa0a660f in accounts_user_proxy_g_signal (proxy=0xa28130, sender_name=0x7fe0e000a2f0 ":1.1198", 
    signal_name=0x7fe0e000a720 "Changed", parameters=0x7fe0e003e670) at accounts-user-generated.c:4873
#18 0x00007fe0f8729a3e in ffi_call_unix64 ()
   from /nix/store/6z0spj65xwl2wf7dbn0fd8jxcka3yx3h-libffi-3.2.1/lib/../lib64/libffi.so.6
#19 0x00007fe0f8728a03 in ffi_call () from /nix/store/6z0spj65xwl2wf7dbn0fd8jxcka3yx3h-libffi-3.2.1/lib/../lib64/libffi.so.6
#20 0x00007fe0f893f945 in g_cclosure_marshal_generic (closure=0x9fc250, return_gvalue=0x0, n_param_values=4, 
    param_values=0x7ffcfe4c7d90, invocation_hint=0x7ffcfe4c7d40, marshal_data=0x7fe0fa0a63c9 <accounts_user_proxy_g_signal>)
    at gclosure.c:1490
#21 0x00007fe0f893e808 in g_type_class_meta_marshal (closure=0x9fc250, return_value=0x0, n_param_values=4, 
    param_values=0x7ffcfe4c7d90, invocation_hint=0x7ffcfe4c7d40, marshal_data=0x90) at gclosure.c:997
#22 0x00007fe0f893e124 in g_closure_invoke (closure=0x9fc250, return_value=0x0, n_param_values=4, param_values=0x7ffcfe4c7d90, 
    invocation_hint=0x7ffcfe4c7d40) at gclosure.c:804
#23 0x00007fe0f895bd34 in signal_emit_unlocked_R (node=0x9fc280, detail=0, instance=0xa28130, emission_return=0x0, 
    instance_and_params=0x7ffcfe4c7d90) at gsignal.c:3673
#24 0x00007fe0f895ae0e in g_signal_emit_valist (instance=0xa28130, signal_id=8, detail=0, var_args=0x7ffcfe4c8040)
    at gsignal.c:3391
#25 0x00007fe0f895b3ab in g_signal_emit (instance=0xa28130, signal_id=8, detail=0) at gsignal.c:3447
#26 0x00007fe0f9d819fb in on_signal_received (connection=0x9ff080, sender_name=0x7fe0e0042e20 ":1.1198", 
    object_path=0x7fe0e000a0c0 "/org/freedesktop/Accounts/User1000", 
    interface_name=0x7fe0e000a3a0 "org.freedesktop.Accounts.User", signal_name=0x7fe0e0003c60 "Changed", 
    parameters=0x7fe0e003e670, user_data=0xa30b10) at gdbusproxy.c:918
#27 0x00007fe0f9d6eb57 in emit_signal_instance_in_idle_cb (data=0x7fe0e001f3a0) at gdbusconnection.c:3720
#28 0x00007fe0f84479f0 in g_idle_dispatch (source=0x7fe0e000e390, callback=0x7fe0f9d6ea4c <emit_signal_instance_in_idle_cb>, 
    user_data=0x7fe0e001f3a0) at gmain.c:5535
#29 0x00007fe0f8444e68 in g_main_dispatch (context=0xa00430) at gmain.c:3177
#30 0x00007fe0f8445d7f in g_main_context_dispatch (context=0xa00430) at gmain.c:3830
#31 0x00007fe0f8445f72 in g_main_context_iterate (context=0xa00430, block=1, dispatch=1, self=0x9ebc90) at gmain.c:3903
#32 0x00007fe0f84463ac in g_main_loop_run (loop=0xa0d5c0) at gmain.c:4099
#33 0x000000000040b784 in main ()
```
Stack trace of `gdm` from a coredump, with regular libraries:
```
#0  0x00007f9bc636a360 in g_str_hash () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libglib-2.0.so.0
#1  0x00007f9bc63697a4 in g_hash_table_lookup () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libglib-2.0.so.0
#2  0x00007f9bc7f5233c in on_user_changed () from /nix/store/4pn80x8l4j88dww9y22m25h8l61nsw8n-accountsservice-0.6.50/lib/libaccountsservice.so.0
#3  0x00007f9bc685ea7d in g_closure_invoke () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#4  0x00007f9bc687180e in signal_emit_unlocked_R () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#5  0x00007f9bc6879ec5 in g_signal_emit_valist () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#6  0x00007f9bc687a8df in g_signal_emit () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#7  0x00007f9bc664ba3e in ffi_call_unix64 () from /nix/store/6z0spj65xwl2wf7dbn0fd8jxcka3yx3h-libffi-3.2.1/lib/../lib64/libffi.so.6
#8  0x00007f9bc664aa03 in ffi_call () from /nix/store/6z0spj65xwl2wf7dbn0fd8jxcka3yx3h-libffi-3.2.1/lib/../lib64/libffi.so.6
#9  0x00007f9bc685f279 in g_cclosure_marshal_generic () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#10 0x00007f9bc685ea7d in g_closure_invoke () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#11 0x00007f9bc687180e in signal_emit_unlocked_R () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#12 0x00007f9bc6879430 in g_signal_emitv () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#13 0x00007f9bc7f65a0d in accounts_user_proxy_g_signal () from /nix/store/4pn80x8l4j88dww9y22m25h8l61nsw8n-accountsservice-0.6.50/lib/libaccountsservice.so.0
#14 0x00007f9bc664ba3e in ffi_call_unix64 () from /nix/store/6z0spj65xwl2wf7dbn0fd8jxcka3yx3h-libffi-3.2.1/lib/../lib64/libffi.so.6
#15 0x00007f9bc664aa03 in ffi_call () from /nix/store/6z0spj65xwl2wf7dbn0fd8jxcka3yx3h-libffi-3.2.1/lib/../lib64/libffi.so.6
#16 0x00007f9bc685f279 in g_cclosure_marshal_generic () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#17 0x00007f9bc685ea7d in g_closure_invoke () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#18 0x00007f9bc6871598 in signal_emit_unlocked_R () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#19 0x00007f9bc6879ec5 in g_signal_emit_valist () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#20 0x00007f9bc687a8df in g_signal_emit () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgobject-2.0.so.0
#21 0x00007f9bc7c6721c in on_signal_received () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgio-2.0.so.0
#22 0x00007f9bc7c567b4 in emit_signal_instance_in_idle_cb () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgio-2.0.so.0
#23 0x00007f9bc637adb5 in g_main_context_dispatch () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libglib-2.0.so.0
#24 0x00007f9bc637b180 in g_main_context_iterate.isra () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libglib-2.0.so.0
#25 0x00007f9bc637b492 in g_main_loop_run () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libglib-2.0.so.0
#26 0x000000000040b784 in main ()
```
