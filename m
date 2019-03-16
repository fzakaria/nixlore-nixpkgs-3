From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musl Haskell cross-build: <command line>: can't load .so/.DLL for: libgmp.so
Date: Sat, 16 Mar 2019 17:31:57 +0000
Message-ID: <57757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57757
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'd like to build Haskell programs statically, [e.g. `cachix`](https://github.com/cachix/cachix/issues/184) and others. I had good success using https://github.com/input-output-hk/haskell.nix/, but I’d like to be able to use plain nixpkgs as well.

So when trying to do a `musl64` cross build of Haskell libraries, some (but not all!) fail late during the build with the error message
```
<command line>: can't load .so/.DLL for: libgmp.so (libgmp.so: cannot open shared object file: No such file or directory)
```
This is after running haddock, so pretty late in the process. I can’t tell what exactly is trying to load `libgmp.so`.

### Steps to reproduce
```
nix-build  -A pkgsCross.musl64.haskellPackages.generics-sop
```
on current `master` (3aecf21239d105aadad229595348a0da4bcdbcd8)

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-2-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - nixpkgs: `/home/jojo/.nix-defexpr/channels/nixpkgs`
```
(that’s odd, I think I do have a multi-user setup. Certainly I need `NIX_REMOTE=daemon` to build anything)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57757
