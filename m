From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus-mozc not starting (possibly libc-related)
Date: Sun, 03 Dec 2017 13:38:30 +0000
Message-ID: <32273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32273
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of a few days ago on nixos-unstable, switching to Mozc in IBus does not change the input method to IBus. When running `ibus-daemon -rxv`, the error message is the following.

```
/nix/store/0115hc0qrbam4cn1dy2578sxa5k70lij-ibus-mozc-2.20.2673.102/lib/ibus-mozc/ibus-engine-mozc: relocation error: /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libresolv.so.2: symbol __res_maybe_init, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference

(ibus-ui-gtk3:2647): IBUS-WARNING **: ibus_bus_call_sync: org.freedesktop.IBus.SetGlobalEngine: GDBus.Error:org.freedesktop.DBus.Error.Failed: Set global engine failed: Timeout was reached

(ibus-ui-gtk3:2647): IBUS-WARNING **: panel.vala:951: Switch engine to mozc-jp failed.
```

### Steps to reproduce

1. Start IBus in a non-Mozc input method.
2. Switch to Mozc using keyboard or panel menu.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 18.03.git.4e7deb7 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `""`
 - nixpkgs: `/home/james/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32273
