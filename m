From: "mupfdev" <mupfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emscriptenPackages.libxml2 fails to build
Date: Tue, 19 Jun 2018 09:38:38 +0000
Message-ID: <42216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42216
X-GitHub-Login: mupfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

@edolstra @qknight

```
[…]
make[2]: Leaving directory '/build/libxml2-2.9.7'
Making all in doc
make[2]: Entering directory '/build/libxml2-2.9.7/doc'
Making all in .
make[3]: Entering directory '/build/libxml2-2.9.7/doc'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/libxml2-2.9.7/doc'
Making all in devhelp
make[3]: Entering directory '/build/libxml2-2.9.7/doc/devhelp'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libxml2-2.9.7/doc/devhelp'
Making all in examples
make[3]: Entering directory '/build/libxml2-2.9.7/doc/examples'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libxml2-2.9.7/doc/examples'
make[2]: Leaving directory '/build/libxml2-2.9.7/doc'
Making all in example
make[2]: Entering directory '/build/libxml2-2.9.7/example'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/libxml2-2.9.7/example'
Making all in xstc
make[2]: Entering directory '/build/libxml2-2.9.7/xstc'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/libxml2-2.9.7/xstc'
make[1]: Leaving directory '/build/libxml2-2.9.7'
running tests
================= testing xmllint using node =================
warning: unresolved symbol: deflateInit2_
warning: unresolved symbol: inflateEnd
warning: unresolved symbol: deflateEnd
warning: unresolved symbol: inflate
warning: unresolved symbol: gzopen
warning: unresolved symbol: inflateInit2_
warning: unresolved symbol: deflate
warning: unresolved symbol: gzdirect
warning: unresolved symbol: gzread
warning: unresolved symbol: gzdopen
warning: unresolved symbol: gzwrite
warning: unresolved symbol: crc32
warning: unresolved symbol: gzclose
INFO:root:generating system asset: optimizer.2.exe... (this will be cached in "/build/.emscripten_cache/asmjs/optimizer.2.exe" for subsequent builds)
INFO:root: - ok
builder for '/nix/store/mg9r1dhdnk3a3gdakdgm4wjn13y06s51-emscripten-libxml2-2.9.7.drv' failed with exit code 1
cannot build derivation '/nix/store/k5ky3d0s95a9ykzy614gg5v1z4kqhx4v-ertes-dev.drv': 1 dependencies couldn't be built
```

### Steps to reproduce

`nix-shell -p emscriptenPackages.libxml2`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.47, NixOS, 18.03.132596.c58d0fc3677 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(micha): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42216
