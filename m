From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-test: Allow overriding kernel packages
Date: Fri, 20 Sep 2019 22:33:38 +0000
Message-ID: <67203.rc326823285@nixpkgs.nixlore.dev>
In-Reply-To: <67203.rc326797324@nixpkgs.nixlore.dev>
References: <67203@nixpkgs.nixlore.dev> <67203.rc326797324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67203#discussion_r326823285
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -1,5 +1,5 @@
>  { system ? builtins.currentSystem,
> -  config ? {},
> +  config ? { boot.kernelPackages = pkgs.linuxPackages_latest; },
>    pkgs ? import ../.. { inherit system config; }

I don't see any test using the nixpkgs config as a NixOS config? They all pass it to `import <nixpkgs> { inherit config; }`, where a NixOS config makes no sense at all.

If you want it to support passing in arbitrary NixOS configs you need to do something like this:
```nix
{ nixosConfiguration ? {}
, ...
}:
let
  kernelPackages = (import ../../nixos {
    configuration = nixosConfiguration;
  }).config.boot.kernelPackages;
in ...
```
