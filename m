From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `buildTools = [ ghcjs ];` results in file permission error
Date: Sat, 12 Sep 2015 18:46:59 +0000
Message-ID: <9802.c139809228@nixpkgs.nixlore.dev>
In-Reply-To: <9802@nixpkgs.nixlore.dev>
References: <9802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9802#issuecomment-139809228
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my problem was that I had ended up mixing up `pkgs.haskellPackages.callPackage` with a derivation that used `ghcjs`. Modifying the code so that it uses `pkgs.haskell.packages.ghcjs.callPackage` instead solves the collision error message. However, I now get the following error:
```
these derivations will be built:
  /nix/store/sj3i553ka89nzwj4jikmjplzm3if9v0c-ghcjs-0.1.0.drv
building path(s) ‘/nix/store/m9pj4b51h0nxqhpwfw9k0iz501lm2y3s-ghcjs-0.1.0’
created 335 symlinks in user environment
ghcjs-pkg-0.1.0-7.10.2: /nix/store/m9pj4b51h0nxqhpwfw9k0iz501lm2y3s-ghcjs-0.1.0/lib/ghcjs-0.1.0/package.conf.d/package.cache: you don't have permission to modify this file
builder for ‘/nix/store/sj3i553ka89nzwj4jikmjplzm3if9v0c-ghcjs-0.1.0.drv’ failed with exit code 1
error: build of ‘/nix/store/sj3i553ka89nzwj4jikmjplzm3if9v0c-ghcjs-0.1.0.drv’ failed
/home/vagrant/.nix-profile/bin/nix-shell: failed to build all dependencies
```
Strangely enough, I don't get this error with `nix-shell --pure -p haskell.compiler.ghcjs`, but I do when using the `*.nix` file. `chmod`-ing the file listed in the error message and its containing folder(s) solves the error, but that's obviously not a viable solution.

---

Contents of the `*.nix` file:
```
{ nixpkgs ? import <nixpkgs> {} }:

let

  inherit (nixpkgs) pkgs;

  f = { mkDerivation }:
      mkDerivation {
        pname = "foo";
        version = "0.0.0";
        src = ./.;
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [ ];
        executableHaskellDepends = [ ];
        buildTools = [ pkgs.haskell.compiler.ghcjs ];
        license = "undefined";
      };

  drv = pkgs.haskell.packages.ghcjs.callPackage f {};

in

  if pkgs.lib.inNixShell then drv.env else drv
```
