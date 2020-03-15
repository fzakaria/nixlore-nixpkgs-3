From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Sun, 15 Mar 2020 01:54:13 +0000
Message-ID: <81626.c599157163@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-599157163
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to bring down the number of failing tests to 22 with `nix run -f . gnome-desktop-testing -c gnome-desktop-testing-runner -d $(nix-build -A gjs.installedTests --no-out-link)/share`. The remaining now fail on:

```
(process:17985): GLib-GObject-WARNING **: 02:47:40.670: cannot register existing type 'GDBusConnection'
(process:17985): GLib-GObject-WARNING **: 02:47:40.670: cannot register existing type 'GInitable'
(process:17985): GLib-GObject-CRITICAL **: 02:47:40.670: g_type_interface_add_prerequisite: assertion 'G_TYPE_IS_INTERFACE (interface_type)' failed
(process:17985): GLib-CRITICAL **: 02:47:40.670: g_once_init_leave: assertion 'result != 0' failed
(process:17985): GLib-GObject-CRITICAL **: 02:47:40.670: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed
(process:17985): GLib-GObject-WARNING **: 02:47:40.670: cannot register existing type 'GAsyncInitable'
(process:17985): GLib-GObject-CRITICAL **: 02:47:40.670: g_type_interface_add_prerequisite: assertion 'G_TYPE_IS_INTERFACE (interface_type)' failed
(process:17985): GLib-CRITICAL **: 02:47:40.670: g_once_init_leave: assertion 'result != 0' failed
(process:17985): GLib-GObject-CRITICAL **: 02:47:40.670: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed
(process:17985): GLib-CRITICAL **: 02:47:40.670: g_once_init_leave: assertion 'result != 0' failed
(process:17985): Gjs-WARNING **: 02:47:40.670: JS ERROR: Error: Unsupported type (null), deriving from fundamental (null)
```

I thought `cannot register existing type 'GDBusConnection'` was caused by a missing typelib for some reason but adding `glib` does not help.

**Edit:** The issue was indeed with missing typelibs, only glib’s typelibs are part of `gobject-introspection` package, not `glib`.
