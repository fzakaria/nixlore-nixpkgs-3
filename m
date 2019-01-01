From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken packages in stable release
Date: Tue, 01 Jan 2019 15:44:02 +0000
Message-ID: <53146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53146
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A few things seem broken on "18.09.1829.0396345b794" version of nixos. in particularly I get this error on a rebuild

```
fixed-output derivation produced path '/nix/store/bmh2s8hlc3jmllajarl1f9f3y38mvc9x-0a3755c1799d3a4dc1875d4c59c7c568a64c8456.patch' with sha256 hash '1flnxgjjrrlzdk5klx47l8y8rg1vmzdd9vhzxxq6wiwyvd4bd92r' instead of the expected hash '0bizaf2yf93hwkrrjcl3fhawyhmw9dzq9pc283dxmmpxqvvif5xg'
building '/nix/store/5i8qb77lb7arih9ikxw6l2h47hvdhkk6-67.patch.drv'...
cannot build derivation '/nix/store/ymk2wp9r3v7pja2h2gcy5xhywymgs07y-network-manager-1.12.2.drv': 1 dependencies couldn't be built
```
and cannot build docker
```
ok      cmd/vet/internal/cfg    0.136s
  g++ '-DU_COMMON_IMPLEMENTATION=1' '-DU_I18N_IMPLEMENTATION=1' '-DU_IO_IMPLEMENTATION=1' '-DU_TOOLUTIL_IMPLEMENTATION=1' '-DU_ATTRIBUTE_DEPRECATED=' '-D_CRT_SECURE_NO_DEPRECATE=' '-DU_STATIC_IMPLEMENTATION=1' '-DUCONFIG_NO_SERVICE=1' '-DUCONFIG_NO_REGULAR_EXPRESSIONS=1' '-DU_ENABLE_DYLOAD=0' '-DU_HAVE_STD_STRING=0' '-DUCONFIG_NO_BREAK_ITERATION=0' -I../deps/icu-small/source/common -I../deps/icu-small/source/i18n -I../deps/icu-small/source/tools/toolutil  -pthread -Wall -Wextra -Wno-unused-parameter -m64 -Wno-deprecated-declarations -O3 -fno-omit-frame-pointer -fno-exceptions -std=gnu++0x -frtti -MMD -MF /build/node-v8.14.1/out/Release/.deps//build/node-v8.14.1/out/Release/obj.host/icutools/deps/icu-small/source/i18n/standardplural.o.d.raw   -c -o /build/node-v8.14.1/out/Release/obj.host/icutools/deps/icu-small/source/i18n/standardplural.o ../deps/icu-small/source/i18n/standardplural.cpp
2019/01/01 15:29:25 Failed: exit status 1
```

I think both of these problems are already resolved on git just wanted to point these out somewhere so release managers can be sure to see it.

### Steps to reproduce



## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.12, NixOS, 18.09.1814.33000fe7cab (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1829.0396345b794"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53146
