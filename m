From: "fatmalama" <fatmalama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 17 Oct 2019 02:37:52 +0000
Message-ID: <43795.c542970761@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-542970761
X-GitHub-Login: fatmalama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please see the `README` of the project, it explains that `master/default.nix` is a minimal example you should not use, and which other parts you should use.

there is no example other than the minimal and the stack one which is kinda useless to anything but stack projects; the README does not go into detail in 'arbitrary packages' tbh I've been coming up with my own weird way of piecing things together too, and after a year learning nix I haven't found a satisfying solution to using them

this was my last attempt. it somehow ends up depending on building nix and it fails
```
{ pkgs? ((import (builtins.fetchGit {
  url = "https://github.com/nh2/nixpkgs.git";
  ref = "refs/heads/static-haskell-nix-2019-08-10-issue-66490-zlib-cleanup";
  rev = "b577340eb5bc3b72549f0544b50e2e37df78bf12";
}) {}).pkgsMusl)
, compiler? "ghc865"
, strip? true}:

let ghc = pkgs.haskell.packages.${compiler};
    inherit (pkgs.haskell.lib) overrideCabal;
    drv = overrideCabal (ghc.callCabal2nix "fingerdir" ./. {})
          (old: old // {
            isLibrary = false;
            isExecutable = true;
            enableSharedExecutables = false;
            enableSharedLibraries = false;
            configureFlags = [
              "--ghc-option=-optl=-static"
              "--extra-lib-dirs=${pkgs.gmp6.override { withStatic = true; }}/lib"
              "--extra-lib-dirs=${pkgs.zlib.static}/lib"
              "--extra-lib-dirs=${pkgs.libffi.overrideAttrs (old: { dontDisableStatic = true; })}/lib"
            ] ++ pkgs.lib.optionals (!strip) [
              "--disable-executable-stripping"
            ];
          });

in if pkgs.lib.inNixShell then drv.env else drv
```
