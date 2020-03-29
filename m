From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sun, 29 Mar 2020 16:13:56 +0000
Message-ID: <61253.c605660565@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-605660565
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to get past this hang by using the [`nix-data`](https://github.com/nix-community/nix-data/blob/master/overlays.nix) overlay! I'm still tracking down exactly what caused it, but I suspect that the hang only occurs if `numpy` is compiled against `openblas`, and works when compiled against `mkl`. Will take me a while to sort out due to hours long compilation times...

nix-diff: https://gist.github.com/tbenst/2e3fcf3c1f7b2e4351c8f62034a31829

EDIT: going to use this comment as notes for posterity...

I can confirm that overriding `opencv` `buildInput` gives same error that @jonringer reported (commit [50a64b1](https://github.com/NixOS/nixpkgs/commit/50a64b15dae868b126cd467671a9422c874cbe31) has these lines in [python-packages](https://github.com/NixOS/nixpkgs/blob/50a64b15dae868b126cd467671a9422c874cbe31/pkgs/top-level/python-packages.nix#L2242) but this does not work. @deliciouslytyped is correct, that this must be done in an overlay.

Now building:
```nix
let
  nixpkgsSHA = "50a64b15dae868b126cd467671a9422c874cbe31";
  # nixpkgsSHA = "50a64b15dae868b126cd467671a9422c874cbe31"; # TODO try another SHA
  pkgs = import (fetchTarball
    "https://github.com/tbenst/nixpkgs/archive/${nixpkgsSHA}.tar.gz") {
      system = builtins.currentSystem;
      overlays = [ (self: super: {
        opencv3 = super.opencv3.override {enableFfmpeg = true;};
        pythonOverrides = python-self: python-super: {
          numpy = python-super.numpy.override { blas = super.mkl; };
        };
        python3 = super.python3.override {
          packageOverrides = self.pythonOverrides;
        };
      }) ];
      config = with pkgs.stdenv; {
        whitelistedLicenses = with lib.licenses; [
          unfreeRedistributable
          issl
         ];
        allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
          "cudnn_cudatoolkit"
          "cudatoolkit"
        ];
      };
    };

in
pkgs.python3Packages.deeplabcut
```
