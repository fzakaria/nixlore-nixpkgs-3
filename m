From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pitivi: proxymanager error
Date: Thu, 22 Feb 2018 06:52:31 +0000
Message-ID: <35318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35318
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I get this errors when i start Pitivi:
```
[davidak@X230:~]$ nix-shell --pure -p pitivi --command pitivi

** (.pitivi-wrapped:32692): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Missing soft dependency:
- pycanberra not found on the system
    -> enables sound notifications when rendering is complete

(.pitivi-wrapped:32692): GLib-GIO-CRITICAL **: g_dbus_proxy_new_sync: assertion 'G_IS_DBUS_CONNECTION (connection)' failed
ERROR 07:44:45 proxymanager      <ProxyManager at 0x7fb322b3c120> __init__: Not supporting any proxy formats! (../../nix/store/q83spj4cxqqzs6r83sjh4rnbndnmsplj-pitivi-0.96/lib/pitivi/python/pitivi/utils/proxy.py:123)
```
### Steps to reproduce

see above

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.3001.395fe7f8bcb (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(davidak): `""`
 - channels(root): `"nixos-17.09.3001.395fe7f8bcb, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35318
