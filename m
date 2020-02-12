From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSUserEnv on non-x86
Date: Wed, 12 Feb 2020 15:14:02 +0000
Message-ID: <79926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79926
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On non-x86 machines the `multiPkg` parameter needs to explicitly set to `null` at the use-site, so `buildFHSUserEnv` won't try to get `pkgsi686Linux`.

https://github.com/NixOS/nixpkgs/blob/ef38093b13e0eb522e59a03a51af6154621b1c90/pkgs/build-support/build-fhs-userenv/env.nix#L4

https://github.com/NixOS/nixpkgs/blob/ef38093b13e0eb522e59a03a51af6154621b1c90/pkgs/build-support/build-fhs-userenv/env.nix#L26

https://github.com/NixOS/nixpkgs/blob/ef38093b13e0eb522e59a03a51af6154621b1c90/pkgs/build-support/build-fhs-userenv/env.nix#L35

**To Reproduce**
Steps to reproduce the behavior:
1. be on anything else than x86
2. try commenting out the multiPkgs line and run nix-shell again
 ```
$ cat shell.nix 
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "TestEnv";
  multiPkgs = null;
  targetPkgs = pkgs: with pkgs; [ x y z ];
}).env
```
**Expected behavior**
Not having to set an unused option to `null`, which is achieved either by:
1.  `pkgsi686Linux` (defined in `pkgs/top-level/stage.nix`) should be replaced by a general  wrapper for 32 bit package sets for the current architecture
2. `multiPkgs` should be a synonym for `targetPkgs` on non-x86
3. (trivial) `multiPkgs` should default to `null`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79926
