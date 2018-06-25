From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [callCabal2nix] copyFile: does not exist (No such file or directory) due to symlink file.
Date: Mon, 25 Jun 2018 03:52:13 +0000
Message-ID: <42550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42550
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I build using `nix-build default.nix` I got the following error:
```
ignoring (possibly broken) abi-depends field for packages
haddockPhase
installing
LICENSE: copyFile: does not exist (No such file or directory)
builder for '/nix/store/pbcchaj5zwzjp364hgq1g9p97jslrr11-hspec-core-2.5.1.drv' failed with exit code 1
cannot build derivation '/nix/store/wdnl0hxc9pk6455c7r6n6wjw57hx0d2w-hspec-2.5.1.drv': 1 dependencies couldn't be built
building '/nix/store/j4pag42mjj3dyfiyr4yb1ivh3pq18lns-uuid-types-1.0.3.drv'...
```
Then I look into the sourc repo `https://github.com/hspec/hspec` and found that inside `hspec-*` folder, all the `LICENSE` file were symlinked to the root folder.

### Steps to reproduce
clone hspec and then make the following `*.nix` file in your separate project folder:
```
let

  # Import tools
  haskellPackages = pkgs.haskell.packages.ghc822;
  lib = pkgs.lib;
  servant         = import ./nixdeps/servant.nix;

  hspec-src       = ../hspec; # <--- where you put hspec git clone;

  fast = p: pkgs.haskell.lib.dontHaddock (pkgs.haskell.lib.dontCheck p);

  config = { allowUnfree = true; };
  overlays = [
    (newPkgs: oldPkgs: {
      myHaskellPackages = oldPkgs.haskell.packages.ghc822.override {
        overrides = newHaskellPkgs: oldHaskellPkgs: {
          servant =
            newHaskellPkgs.callCabal2nix "servant" "${servant}/servant" {};
          hspec =        
            fast (newHaskellPkgs.callCabal2nix "hspec" "${hspec-src}/" {});
          hspec-core =
            fast (newHaskellPkgs.callCabal2nix "hspec-core" "${hspec-src}/hspec-core" {});
       };
      };
    })
  ];

  nixpkgs = import ./nixdeps/nixpkgs.nix;
  pkgs = import nixpkgs { inherit config overlays; };
in
  {
    inherit (pkgs.myHaskellPackages) servant;
  }
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.49, NixOS, 18.03.132684.f3c913d466f (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132684.f3c913d466f"`
 - channels(rizilab): `"nixosUnstable-18.09pre142796.4b649a99d84, nixosUnstableSmall-18.09pre142840.e701948f5a3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42550
