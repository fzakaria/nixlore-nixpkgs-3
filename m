From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glimpse: init at 0.1.2
Date: Sat, 11 Apr 2020 22:17:27 +0000
Message-ID: <81563.c612524623@nixpkgs.nixlore.dev>
In-Reply-To: <81563@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563#issuecomment-612524623
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``````
Glimpse version 2.10.12
git-describe: f32663b334
C compiler:
gcc-9.3.0
using GEGL version 0.4.22 (compiled against version 0.4.22)
using GLib version 2.64.1 (compiled against version 2.64.1)
using GdkPixbuf version 2.40.0 (compiled against version 2.40.0)
using GTK+ version 2.24.32 (compiled against version 2.24.32)
using Pango version 1.44.7 (compiled against version 1.44.7)
using Fontconfig version 2.12.6 (compiled against version 2.12.6)
using Cairo version 1.16.0 (compiled against version 1.16.0)

```
> fatal error: Segmentation fault

Stack trace:
```
/nix/store/f30pn34ljwppl5bsrarszgdk4bly4p9b-glimpse-0.1.2/lib/libgimpbase-2.0.so.0(gimp_stack_trace_print+0x398)[0x7f532881f418]
./result/bin/glimpse[0x4ac6e0]
./result/bin/glimpse[0x4acb08]
./result/bin/glimpse[0x4ad199]
/nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libpthread.so.0(+0x12f70)[0x7f5327c22f70]
./result/bin/glimpse(gimp_param_spec_layer_id+0x64)[0x82be64]
./result/bin/glimpse(gimp_pdb_compat_param_spec+0x1c7)[0x746aa7]
./result/bin/glimpse(gimp_plug_in_handle_message+0x11a9)[0x7534e9]
./result/bin/glimpse(gimp_plug_in_manager_call_query+0x191)[0x761b41]
./result/bin/glimpse(gimp_plug_in_manager_restore+0x796)[0x759ab6]
./result/bin/glimpse[0x77776d]
/nix/store/idqwnnq6a1mzci2fi2rc26wqz9s0aa4a-glib-2.64.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x1a2)[0x7f5327f9aec2]
/nix/store/idqwnnq6a1mzci2fi2rc26wqz9s0aa4a-glib-2.64.1/lib/libgobject-2.0.so.0(+0x2753e)[0x7f5327fad53e]
/nix/store/idqwnnq6a1mzci2fi2rc26wqz9s0aa4a-glib-2.64.1/lib/libgobject-2.0.so.0(g_signal_emit_valist+0xbdf)[0x7f5327fb8fef]
/nix/store/idqwnnq6a1mzci2fi2rc26wqz9s0aa4a-glib-2.64.1/lib/libgobject-2.0.so.0(g_signal_emit+0x8f)[0x7f5327fb997f]
./result/bin/glimpse(gimp_restore+0x102)[0x776cf2]
./result/bin/glimpse(app_run+0x49b)[0x4ac00b]
./result/bin/glimpse(main+0x37e)[0x4ab7be]
/nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/libc.so.6(__libc_start_main+0xeb)[0x7f5327a74d8b]
./result/bin/glimpse(_start+0x2a)[0x4ab94a]

````
