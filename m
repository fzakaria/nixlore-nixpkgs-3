From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callCabal2nix fails
Date: Wed, 02 Oct 2019 12:42:47 +0000
Message-ID: <70250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70250
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to build a Haskell package I get
```
[sundials@CUDA:~/chebApprox]$ nix-build release.nix
building '/nix/store/h5d9w5vi3xv1mq4s2v5szsg2rkyimg6l-cabal2nix-accelerate-llvm.drv'...
installing
error: creating directory '/nix/var': Permission denied
error: creating directory '/nix/var': Permission denied
** need a revision for VCS when the hash is given. skipping.
** need a revision for VCS when the hash is given. skipping.
** need a revision for VCS when the hash is given. skipping.
** need a revision for VCS when the hash is given. skipping.
cabal2nix: user error (Failed to fetch source. Does this source exist? Source {sourceUrl = "/nix/store/80i4d2d1kcw74dhm8l3ryc85ilzcy014-source", sourceRevision = "", sourceHash = Guess "\
", sourceCabalDir = ""})
builder for '/nix/store/h5d9w5vi3xv1mq4s2v5szsg2rkyimg6l-cabal2nix-accelerate-llvm.drv' failed with exit code 1
error: build of '/nix/store/h5d9w5vi3xv1mq4s2v5szsg2rkyimg6l-cabal2nix-accelerate-llvm.drv' failed
(use '--show-trace' to show detailed location information)
```
**To Reproduce**
Steps to reproduce the behavior:
1. `git clone https://github.com/idontgetoutmuch/chebApprox.git`
2. `cd chebApprox`
3. `nix-build bugReport.nix`

**Expected behavior**
I expect the Haskell package to build without error.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
[sundials@CUDA:~/chebApprox]$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.09.git.latest0 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
**Other**

Just in case someone can spot the problem at a glance here is the nix derivation
```
let
  foo = self: super: {
    haskell = super.haskell // { packageOverrides =
      hself: hsuper: {
        accelerate = super.haskell.lib.dontCheck (
          hself.callCabal2nix "accelerate" (builtins.fetchGit {
            url = "https://github.com/AccelerateHS/accelerate.git";
            rev = "a7b685352330ebf7d8794aed64663a9ee92dcdab";
          }) {}
        );
        # accelerate-llvm = super.haskell.lib.dontCheck (hself.callPackage /home/sundials/accelerate-llvm/accelerate-llvm { });                                                            
        accelerate-llvm = super.haskell.lib.dontCheck (
          hself.callCabal2nix "accelerate-llvm" (builtins.fetchGit {
            url = "https://github.com/AccelerateHS/accelerate-llvm";
            rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
          }) { subpath = "accelerate-llvm"; }
        );
        # accelerate-llvm-ptx = super.haskell.lib.dontCheck (hself.callPackage /home/sundials/accelerate-llvm/accelerate-llvm-ptx { });                                                    
        accelerate-llvm-ptx = super.haskell.lib.dontCheck (
          hself.callCabal2nix "accelerate-llvm-ptx" (builtins.fetchGit {
            url = "https://github.com/AccelerateHS/accelerate-llvm";
            rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
          }) { subpath = "accelerate-llvm-ptx"; }
        );
        # accelerate-llvm-native = super.haskell.lib.dontCheck (hself.callPackage /home/sundials/accelerate-llvm/accelerate-llvm-native { });                                              
        accelerate-llvm-native = super.haskell.lib.dontCheck (
          hself.callCabal2nix "accelerate-llvm-native" (builtins.fetchGit {
            url = "https://github.com/AccelerateHS/accelerate-llvm";
            rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
          }) { subpath = "accelerate-llvm-native"; }
        );
        accelerate-fft = super.haskell.lib.dontCheck (
          hself.callCabal2nix "accelerate-fft" (builtins.fetchGit {
            url = "https://github.com/AccelerateHS/accelerate-fft";
            rev = "24de1074001142bf02009ed36479dc9e8e045c61";
          }) {}
        );
        lens-accelerate = super.haskell.lib.dontCheck (
          hself.callCabal2nix "lens-accelerate" (builtins.fetchGit {
            url = "https://github.com/tmcdonell/lens-accelerate";
            rev = "b74eb8098735b1ad6cff3c5655af03d3f29b9f8e";
          }) {}
        );
      };
    };
  };
in

let
  pkgs  = import <nixpkgs> {
    config.allowUnfree = true;
    config.allowBroken = false;
    overlays = [ foo ];
  };
in

let
  pkgs  = import <nixpkgs> {
    config.allowUnfree = true;
    config.allowBroken = false;
    overlays = [ foo ];
  };
in

pkgs.haskellPackages.callPackage ./default.nix {
  accelerate             = pkgs.haskellPackages.accelerate;
  accelerate-llvm-native = pkgs.haskellPackages.accelerate-llvm-native;
  accelerate-fft         = pkgs.haskellPackages.accelerate-fft;
  lens-accelerate        = pkgs.haskellPackages.lens-accelerate;
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70250
