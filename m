From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package for the Polari IRC app
Date: Mon, 08 Dec 2014 16:03:32 +0000
Message-ID: <5264.c66137371@nixpkgs.nixlore.dev>
In-Reply-To: <5264@nixpkgs.nixlore.dev>
References: <5264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5264#issuecomment-66137371
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please don't merge yet, there is an execution problem.

```
$ ./result/bin/polari

(polari:25050): Gdk-WARNING **: The GDK_NATIVE_WINDOWS environment variable is not supported in GTK3.
See the documentation for gdk_window_ensure_native() on how to get native windows.

(polari:25050): GLib-GObject-WARNING **: cannot register existing type 'TpProxy'

(polari:25050): GLib-CRITICAL **: g_once_init_leave: assertion 'result != 0' failed

(polari:25050): GLib-GObject-WARNING **: cannot register existing type 'TpAccountManager'

(polari:25050): GLib-CRITICAL **: g_once_init_leave: assertion 'result != 0' failed

(polari:25050): GLib-GObject-CRITICAL **: g_type_get_qdata: assertion 'node != NULL' failed

(polari:25050): tp-glib-CRITICAL **: tp_proxy_or_subclass_hook_on_interface_add: assertion 'g_type_is_a (proxy_or_subclass, TP_TYPE_PROXY)' failed

(polari:25050): GLib-GObject-CRITICAL **: g_type_get_qdata: assertion 'node != NULL' failed

(polari:25050): tp-glib-CRITICAL **: tp_proxy_subclass_add_error_mapping: assertion 'g_type_is_a (proxy_subclass, tp_type_proxy)' failed
```

and no window appears. Upstream report: https://bugzilla.gnome.org/show_bug.cgi?id=741256
