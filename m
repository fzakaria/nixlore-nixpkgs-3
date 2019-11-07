From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr v52: build on Hydra
Date: Thu, 07 Nov 2019 12:05:20 +0000
Message-ID: <72969.c551052267@nixpkgs.nixlore.dev>
In-Reply-To: <72969@nixpkgs.nixlore.dev>
References: <72969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72969#issuecomment-551052267
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c TBH, I don't even know how to approach this problem:
```
[danbst@station:~]$ /nix/var/nix/profiles/per-user/danbst/firefox-java-1-link/bin/firefox --no-remote                                                                                         
                                                                                                                                                                                              
(firefox:21181): Gtk-WARNING **: Locale not supported by C library.                                                                                                                           
        Using the fallback 'C' locale.                                                                                                                                                        
/nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognutls.so
/nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiolibproxy.so
/nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/vgfiav03nk4z7mnnzfqkgszhgabsbv3i-glib-networking-2.62.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/ags5bbxz1jx92ffnsk3v1wd2g9lx5mg4-gvfs-1.42.1/lib/gio/modules/libgioremote-volume-monitor.so: undefined symbol: g_mount_operation_get_is_tcrypt_system_volume
Failed to load module: /nix/store/ags5bbxz1jx92ffnsk3v1wd2g9lx5mg4-gvfs-1.42.1/lib/gio/modules/libgioremote-volume-monitor.so
1573128121434   addons.repository       WARN    Search failed when repopulating cache
Segmentation fault (core dumped)

[danbst@station:~]$ nix-store -qR /nix/var/nix/profiles/per-user/danbst/firefox-java-1-link/bin/firefox | grep glibc
/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131
/nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27
/nix/store/p3zkm5isp2a2qbb9zyhc7zhfwk8zbdqj-glibc-2.27-bin
/nix/store/lb3kkvyylnbcxn5jad9i11szxlhkpkjq-glibc-2.27-dev
/nix/store/rk71nxcvkrlr1bavp7zic074w5blzc9i-glibc-iconv-2.27
```
