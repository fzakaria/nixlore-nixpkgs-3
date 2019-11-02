From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarts of accountservice crashes gnome3
Date: Sat, 02 Nov 2019 21:46:51 +0000
Message-ID: <47475.c549084112@nixpkgs.nixlore.dev>
In-Reply-To: <47475@nixpkgs.nixlore.dev>
References: <47475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47475#issuecomment-549084112
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a very similar stack trace from `gnome-shell` in my user session after a `system.autoUpgrade`-triggered `nixos-rebuild switch`. I'm not using GDM auto-login.

I don't have debug symbols but here's the stack trace from `coredumpctl debug`. Note that the top of the stack is still in `on_user_changed` in libaccountsservice. When I went looking at the source for these functions, the only thing which made sense was that `act_user_get_user_name` returned `NULL`, which led me to the upstream bug and then to here.

```
#0  0x00007f37f73ff900 in g_str_hash () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libglib-2.0.so.0
#1  0x00007f37f73fe9bf in g_hash_table_lookup () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libglib-2.0.so.0
#2  0x00007f37bf541f88 in on_user_changed () from /nix/store/scr7z07k1cmz98y9zs4sgl785951rywg-accountsservice-0.6.55/lib/libaccountsservice.so.0
#3  0x00007f37f74f6d5d in g_closure_invoke () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#4  0x00007f37f7509b25 in signal_emit_unlocked_R () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#5  0x00007f37f7512a5e in g_signal_emit_valist () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#6  0x00007f37f751311f in g_signal_emit () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#7  0x00007f37f5b95ff0 in ffi_call_unix64 () from /nix/store/fc98gcs4qh953bldnhb7lqqp9fqaxssv-libffi-3.2.1/lib/../lib64/libffi.so.6
#8  0x00007f37f5b9577a in ffi_call () from /nix/store/fc98gcs4qh953bldnhb7lqqp9fqaxssv-libffi-3.2.1/lib/../lib64/libffi.so.6
#9  0x00007f37f74f7552 in g_cclosure_marshal_generic () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#10 0x00007f37f74f6d5d in g_closure_invoke () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#11 0x00007f37f7509b25 in signal_emit_unlocked_R () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#12 0x00007f37f7511c6f in g_signal_emitv () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#13 0x00007f37bf54ad3d in accounts_user_proxy_g_signal () from /nix/store/scr7z07k1cmz98y9zs4sgl785951rywg-accountsservice-0.6.55/lib/libaccountsservice.so.0
#14 0x00007f37f5b95ff0 in ffi_call_unix64 () from /nix/store/fc98gcs4qh953bldnhb7lqqp9fqaxssv-libffi-3.2.1/lib/../lib64/libffi.so.6
#15 0x00007f37f5b9577a in ffi_call () from /nix/store/fc98gcs4qh953bldnhb7lqqp9fqaxssv-libffi-3.2.1/lib/../lib64/libffi.so.6
#16 0x00007f37f74f7552 in g_cclosure_marshal_generic () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#17 0x00007f37f74f6d5d in g_closure_invoke () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#18 0x00007f37f750937d in signal_emit_unlocked_R () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#19 0x00007f37f7512a5e in g_signal_emit_valist () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#20 0x00007f37f751311f in g_signal_emit () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgobject-2.0.so.0
#21 0x00007f37f7643508 in on_signal_received () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgio-2.0.so.0
#22 0x00007f37f7632654 in emit_signal_instance_in_idle_cb () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libgio-2.0.so.0
#23 0x00007f37f74105b8 in g_main_context_dispatch () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libglib-2.0.so.0
#24 0x00007f37f74109a8 in g_main_context_iterate.isra () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libglib-2.0.so.0
#25 0x00007f37f7410ca2 in g_main_loop_run () from /nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/libglib-2.0.so.0
#26 0x00007f37f68a900c in meta_run () from /nix/store/5slnp3vd1y56i07wiyqspvbr5ivna7r0-mutter-3.32.2/lib/libmutter-4.so.0
#27 0x0000000000403782 in main ()
```
