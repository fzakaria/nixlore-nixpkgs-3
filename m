From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr v52: build on Hydra
Date: Thu, 07 Nov 2019 15:01:39 +0000
Message-ID: <72969.c551116610@nixpkgs.nixlore.dev>
In-Reply-To: <72969@nixpkgs.nixlore.dev>
References: <72969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72969#issuecomment-551116610
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c okay, you were partly right about LD_LIBRARY_PATH. If I clear it up, it moves a bit forward. But still, segfault.

Here is repro steps:
```
  ff_java4 = with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/0a70d65fd471e30fc1f300cc4eebaf18b56d90b8.tar.gz) {
    config = {
      firefox = {
        icedtea = true;
      };
    };
  });
    wrapFirefox firefoxPackages.firefox-esr-52 { };
```
Then:
```
[danbst@station:~/dev/nixpkgs]$ LOCALE_ARCHIVE= LD_LIBRARY_PATH= ./result/bin/firefox --no-remote

(firefox:1329): Gtk-WARNING **: Locale not supported by C library.
        Using the fallback 'C' locale.
/nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognutls.so
/nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiolibproxy.so
/nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/ags5bbxz1jx92ffnsk3v1wd2g9lx5mg4-gvfs-1.42.1/lib/gio/modules/libgioremote-volume-monitor.so: undefined symbol: g_mount_operation_get_is_tcrypt_system_volume
Failed to load module: /nix/store/ags5bbxz1jx92ffnsk3v1wd2g9lx5mg4-gvfs-1.42.1/lib/gio/modules/libgioremote-volume-monitor.so

(firefox:1329): Gtk-WARNING **: Locale not supported by C library.
        Using the fallback 'C' locale.
/nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognutls.so
/nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiolibproxy.so
/nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/ags5bbxz1jx92ffnsk3v1wd2g9lx5mg4-gvfs-1.42.1/lib/gio/modules/libgioremote-volume-monitor.so: undefined symbol: g_mount_operation_get_is_tcrypt_system_volume
Failed to load module: /nix/store/ags5bbxz1jx92ffnsk3v1wd2g9lx5mg4-gvfs-1.42.1/lib/gio/modules/libgioremote-volume-monitor.so
Segmentation fault (core dumped)
```

While trying to reproduce I found a nixpkgs commit, where FF 52 is still cached, but doesn't segfault. Which is awesome, now I have 2 different ways to run firefox+java without recompiling:
```
  ff_java3 = with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/26cbfe1035547ddb885f66e52aa0ecc33239ae1f.tar.gz) {
    config = {
      firefox = {
        icedtea = true;
      };
    };
  });
    wrapFirefox firefoxPackages.firefox-esr-52 { };
```
