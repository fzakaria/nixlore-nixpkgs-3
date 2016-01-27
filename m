From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My build expression for pandoc 1.16.0.2 doesn't work on release-15.09
Date: Wed, 27 Jan 2016 11:03:29 +0000
Message-ID: <12547.c175560644@nixpkgs.nixlore.dev>
In-Reply-To: <12547@nixpkgs.nixlore.dev>
References: <12547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12547#issuecomment-175560644
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to compile pandoc_1_16_0_2 after calling overrideCabal on the package as is done for the default pandoc package. Below is the build expression I ended up with. Please close this issue.

Thanks and regards,
Venkat

`shell.nix`
```
{ nixpkgs ? import <nixpkgs> {}, compiler ? "default" }:
let
  inherit (nixpkgs) pkgs;
  haskellPackages = pkgs.recurseIntoAttrs(pkgs.haskellPackages.override {
    overrides = self: super:
    let callPackage = self.callPackage; in {
        thisPackage = callPackage  ./default.nix {};
        pandoc = pkgs.haskell.lib.overrideCabal (pkgs.haskellPackages.pandoc_1_16_0_2.override {
          pandoc-types = haskellPackages.pandoc-types_1_16_0_1;
          cmark = haskellPackages.cmark_0_5_0;
      texmath = haskellPackages.texmath;
      }) (drv: {
          configureFlags = drv.configureFlags or [] ++ ["-fembed_data_files"];
          buildTools = drv.buildTools or [] ++ [self.hsb2hs];
          enableSharedExecutables = false;
          enableSharedLibraries = false;
          isLibrary = false;
          doHaddock = false;
          postFixup = "rm -rf $out/lib $out/nix-support $out/share";
      });
      texmath = pkgs.haskellPackages.texmath.override {
          pandoc-types = haskellPackages.pandoc-types_1_16_0_1;
    };
    };
});
in haskellPackages.thisPackage.env
```
`default.nix`
```
{ mkDerivation, base, pandoc, stdenv, texmath }:
mkDerivation {
  pname = "pandoc-compile";
  version = "0.1.0.0";
  src = ./.;
  isLibrary = false;
  isExecutable = true;
  executableHaskellDepends = [ base pandoc texmath ];
  license = stdenv.lib.licenses.unfree;
}
```
