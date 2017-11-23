From: "other-mickk" <other-mickk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: owncloud-client: Sql cmake module not found
Date: Thu, 23 Nov 2017 22:04:28 +0000
Message-ID: <31992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31992
X-GitHub-Login: other-mickk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

owncloud-client does not build on my end, CMake errors out.

### Steps to reproduce

Try to build via `environment.systemPackages` or e.g. `nix-shell`:

```console
$ nix-shell -p owncloud-client
…snip…
CMake Error at /nix/store/l54fjbz8qn6w3flzj1m0wdr4grgraa4x-qtbase-5.6.3-dev/lib/cmake/Qt5Core/Qt5CoreMacros.cmake:327 (message):
  Can not use "Sql" module which has not yet been found.
Call Stack (most recent call first):
  src/gui/CMakeLists.txt:263 (qt5_use_modules)


-- Configuring incomplete, errors occurred!
…
```

[The full output.](https://pastebin.com/WTAcZp08)

## Technical details

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.58, NixOS, 18.03pre118631.66b63d2f5a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(mickk): `""`
 - channels(root): `"nixos-18.03pre120540.b8f7027360"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Both the user and root profiles are clean as reported by `nix-env -q`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31992
