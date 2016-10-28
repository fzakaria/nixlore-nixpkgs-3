From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: fix kernel override logic
Date: Fri, 28 Oct 2016 15:36:34 +0000
Message-ID: <19855.c256953426@nixpkgs.nixlore.dev>
In-Reply-To: <19855@nixpkgs.nixlore.dev>
References: <19855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855#issuecomment-256953426
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for comments.

Well, I think, one should fix `minimal-kernel.nix` this way:

``` nix
{ config, pkgs, lib, ... }:

with builtins;

let
  configfile = toFile "config" ((lib.concatStringsSep "\n"
    (lib.unique (catAttrs "configLine" config.system.requiredKernelConfig))
  ) + "\n");

  kernel = lib.makeOverridable (kernel: lib.overrideDerivation kernel (origAttrs: {
    allowImportFromDerivation = true;

    configurePhase = ''
      runHook preConfigure
      mkdir -p ../build
      make $makeFlags "''${makeFlagsArray[@]}" mrproper
      make $makeFlags "''${makeFlagsArray[@]}" KCONFIG_ALLCONFIG=${configfile} allnoconfig
      runHook postConfigure
    '';
  })) pkgs.linuxPackages.kernel;

  kernelPackages = pkgs.linuxPackagesFor kernel;
in {
  boot.kernelPackages = kernelPackages;
}
```
