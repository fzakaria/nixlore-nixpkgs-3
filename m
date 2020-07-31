From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarts of accountservice crashes gnome3
Date: Fri, 31 Jul 2020 06:45:27 +0000
Message-ID: <47475.c666959382@nixpkgs.nixlore.dev>
In-Reply-To: <47475@nixpkgs.nixlore.dev>
References: <47475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47475#issuecomment-666959382
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happens on NixOS 20.03 because the fix was never ported.  Here is my backtrace from gdm, which seems to be exactly the same as reported earlier in this thread.
```
#0  0x00007fc222201fc0 in g_str_hash () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libglib-2.0.so.0
#1  0x00007fc22220109f in g_hash_table_lookup () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libglib-2.0.so.0
#2  0x00007fc222197e78 in on_user_changed () from /nix/store/gqqny2pl5zrhcnykspaah25zsacvymgi-accountsservice-0.6.55/lib/libaccountsservice.so.0
#3  0x00007fc2222fcd72 in g_closure_invoke () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#4  0x00007fc22230fb54 in signal_emit_unlocked_R () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#5  0x00007fc222318a7e in g_signal_emit_valist () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#6  0x00007fc2223190bf in g_signal_emit () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#7  0x00007fc221dcfabd in ffi_call_unix64 () from /nix/store/j2fdy70n25zaws892dc95yhj0gfhdxg6-libffi-3.3/lib/../lib64/libffi.so.7
#8  0x00007fc221dce79c in ffi_call_int () from /nix/store/j2fdy70n25zaws892dc95yhj0gfhdxg6-libffi-3.3/lib/../lib64/libffi.so.7
#9  0x00007fc2222fd59c in g_cclosure_marshal_generic () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#10 0x00007fc2222fcd72 in g_closure_invoke () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#11 0x00007fc22230fb54 in signal_emit_unlocked_R () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#12 0x00007fc222317baf in g_signal_emitv () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#13 0x00007fc2221a0c4d in accounts_user_proxy_g_signal () from /nix/store/gqqny2pl5zrhcnykspaah25zsacvymgi-accountsservice-0.6.55/lib/libaccountsservice.so.0
#14 0x00007fc2222fcd72 in g_closure_invoke () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#15 0x00007fc22230f2ce in signal_emit_unlocked_R () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#16 0x00007fc222318a7e in g_signal_emit_valist () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#17 0x00007fc2223190bf in g_signal_emit () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgobject-2.0.so.0
#18 0x00007fc22244f508 in on_signal_received () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgio-2.0.so.0
#19 0x00007fc22243e5c4 in emit_signal_instance_in_idle_cb () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libgio-2.0.so.0
#20 0x00007fc222212c6e in g_main_context_dispatch () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libglib-2.0.so.0
#21 0x00007fc222213020 in g_main_context_iterate.isra () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libglib-2.0.so.0
#22 0x00007fc2222132f3 in g_main_loop_run () from /nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib/libglib-2.0.so.0
#23 0x000000000040c166 in main ()
```
