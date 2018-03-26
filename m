From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus no longer works in firefox or chromium with gnome 3.28
Date: Mon, 26 Mar 2018 10:50:23 +0000
Message-ID: <37853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37853
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It looks like `ibus` just needs to be built with a newer GLib version:

```
❯ chromium
'g_io_module_load': /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so
'g_io_module_load': /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so
'g_io_module_load': /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so
[2526:2598:0326/211404.408130:ERROR:nss_util.cc(724)] After loading Root Certs, loaded==false: NSS error code: -8018

(chromium:2526): Gtk-WARNING **: GModule (/nix/store/7ivgy5mpqy7ds81ca5bdd4nfh6fbnrgx-ibus-with-plugins-1.5.17/lib/gtk-3.0/3.0.0/immodules/im-ibus.so) initialization check failed: GLib version too old (micro mismatch)

(chromium:2526): Gtk-WARNING **: Loading IM context type 'ibus' failed

❯ firefox --no-remote -P
'g_io_module_load': /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so
'g_io_module_load': /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so
'g_io_module_load': /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/d4hnvv8n1ywpa0n8wlcxh8sxsg74waw2-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so

(firefox:1735): Gtk-WARNING **: GModule (/nix/store/7ivgy5mpqy7ds81ca5bdd4nfh6fbnrgx-ibus-with-plugins-1.5.17/lib/gtk-3.0/3.0.0/immodules/im-ibus.so) initialization check failed: GLib version too old (micro mismatch)

(firefox:1735): Gtk-WARNING **: Loading IM context type 'ibus' failed

(firefox:1735): Gtk-WARNING **: GModule (/nix/store/7ivgy5mpqy7ds81ca5bdd4nfh6fbnrgx-ibus-with-plugins-1.5.17/lib/gtk-3.0/3.0.0/immodules/im-ibus.so) initialization check failed: GLib version too old (micro mismatch)

(firefox:1735): Gtk-WARNING **: Loading IM context type 'ibus' failed

(firefox:1735): Gtk-WARNING **: GModule (/nix/store/7ivgy5mpqy7ds81ca5bdd4nfh6fbnrgx-ibus-with-plugins-1.5.17/lib/gtk-3.0/3.0.0/immodules/im-ibus.so) initialization check failed: GLib version too old (micro mismatch)

(firefox:1735): Gtk-WARNING **: Loading IM context type 'ibus' failed

(firefox:1735): Gtk-WARNING **: GModule (/nix/store/7ivgy5mpqy7ds81ca5bdd4nfh6fbnrgx-ibus-with-plugins-1.5.17/lib/gtk-3.0/3.0.0/immodules/im-ibus.so) initialization check failed: GLib version too old (micro mismatch)

(firefox:1735): Gtk-WARNING **: Loading IM context type 'ibus' failed
JavaScript error: jar:file:///nix/store/s0ziqb204b9xzd18cwngiajybqw4lsns-firefox-unwrapped-58.0.2/lib/firefox-58.0.2/omni.ja!/components/XULStore.js, line 70: Error: Can't find profile directory.
```

### Steps to reproduce

Run Gnome 3.28, try to use `mozc` in Firefox or Chromium (notice that it works in other GTK apps).

Relevant bits:

``` 
i18n.inputMethod = {
  enabled = "ibus";
  ibus.engines = with pkgs.ibus-engines; [ mozc uniemoji ];
};
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09.git.56fb68dcef4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/lib/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37853
