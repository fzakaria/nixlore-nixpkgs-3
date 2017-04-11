From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overlays breaks `nix-env -qa` (error in `callPackageWith`)
Date: Tue, 11 Apr 2017 09:31:18 +0000
Message-ID: <24820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24820
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`overlays` breaks `nix-env -qa` with 
```
λ ~ → nix-env -qa                                                                                             
error: cannot import ‘/nix/store/2ds9blg8pbnr0px76gxc88i3z96vagqj-cabal2nix-cicd-shell’, since path ‘/nix/store/wwayr8ya97mmjd3zd3i9w8sn6kx49aps-cabal2nix-cicd-shell.drv’ is not valid, at /nix/store/kf8xvvfyb4psnll7rspw57243x50ih9f-nixos-17.03.917.12a39478fd/nixos/lib/customisation.nix:97:50
```
It points to this snippet:
```
    95	  callPackageWith = autoArgs: fn: args:
    96	    let
    97	      f = if builtins.isFunction fn then fn else import fn;
    98	      auto = builtins.intersectAttrs (builtins.functionArgs f) autoArgs;
    99	    in makeOverridable f (auto // args);

```

### Steps to reproduce

1. Extends nixpkgs by this set of overlays:

https://github.com/CIRB/nixpkgs-config/blob/master/overlays/default.nix#L29-L37

```
self: super:
{
  haskellPackages = super.haskellPackages.override {
    overrides =  hpkgs: _hpkgs: {
      dhall_git = _hpkgs.callCabal2nix "dhall" (super.fetchFromGitHub {
        owner  = "Gabriel439";
        repo   = "Haskell-Dhall-Library";
        rev    = "e7e799f4daf85fb4a916af4eec6a142589b66892";
        sha256 = "0x0i9kncsrhw5ijdi192gqg02k8r4ma8nqx9fmk3m119mvi75har";
      }) {};
      protolude_git = _hpkgs.callCabal2nix "protolude" (super.fetchFromGitHub {
        owner  = "sdiehl";
        repo   = "protolude";
        rev    = "ca5087201b7a2c9c082a4c332b054d3b032a07d1";
        sha256 = "103i2ckvhscw13lxqwgpg4q2j1y4mri8x3nwh4fqj3rjg6bpmfw1";
      }) {};
    };
  };

  cicd-shell = hlib.dontCheck (hlib.dontHaddock
    (super.haskellPackages.callCabal2nix "cicd-shell" (super.fetchgit {
       url = "http://stash.cirb.lan/scm/cicd/cicd-shell.git";
       rev = "c616c787bde6275b130217a6b00b919022ceeff2";
       sha256 = "1472cfhjw7xnp1iwx74vqdpas7q7p4kk0niabdm77494smw8l778";
     }) { dhall = self.haskellPackages.dhall_git;
          protolude = self.haskellPackages.protolude_git;
        }
    ));
}
```

2. Install the cicd-shell with `nix-env -i cicd-shell -f [~/.config/nixpkgs/pin.nix](https://github.com/CIRB/nixpkgs-config/blob/master/pin.nix)

3. On a command line: `nix-env -qa`

## Technical details

* System:  NixOS 17.03.917.12a39478fd (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: https://github.com/CIRB/nixpkgs-config/blob/master/.nixpkgs.json

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24820
