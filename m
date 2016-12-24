From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Sat, 24 Dec 2016 05:35:56 +0000
Message-ID: <21388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is version 2 of my previous pull request (https://github.com/NixOS/nixpkgs/pull/18386).  Compared to my previous pull request, this has a bit of a smaller scope: it does not add a `test` directory and it does not try to fix the deprecated `--with-headers` option used to compile GCC cross-compilers.  Also, it does not do as much fixing of the top-level logic, thanks to the merged pull request https://github.com/NixOS/nixpkgs/pull/19940 by @Ericson2314 which cleaned up a lot of the problems in that area.

This pull request fixes several things about cross-compiling with the `crossSystem` argument:

- It fixes the expressions for several derivations (gcc5, boehmgc, libffi, libxml2, readline, libtool, libiconv) so that their native derivations do not change when the top-level crossSystem argument is provided.
- It avoids using bootstrap tools to compile the cross-compilers; it uses the normal stdenv.

To accomplish these goals, some new things were added:

- stdenv.mkDerivationWithCrossArg
- lib.overrideNativeDrv
- lib.overrideNativeDrvs

###### Motivation for this change

For motivation information, see my comment on the old pull request: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245522662

###### Things done to test

This pull request was tested using the expression here:

https://gist.github.com/DavidEGrayson/8f962b3ec6edf06365ecb0c70a88029f

The tests passed, all the derivations were successfully built, and the rpiHello derivation was successfully run on a Raspberry Pi.  This pull request should not cause a mass rebuild of native derivations.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

######  Future work

Here are some similar things that could be done in the future:

- Search for more improper uses of `stdenv.cross`, possibly remove `stdenv.cross` to prevent future errors.
- Stop using the deprecated --with-headers option to configure GCC cross-compilers.
- Apply these GCC fixes to the GCC 6 expression.
- Get cross-compiling working on Darwin too; this pull request is mainly about getting it to work on Linux.
- Add automated tests to make sure the problems fixed by this PR do not reoccur.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21388
base-commit: c4f46949a6b0c14182ff91c5705aab91d1b2c562
