From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-test: Allow overriding kernel packages
Date: Fri, 20 Sep 2019 20:47:06 +0000
Message-ID: <67203.rc326797324@nixpkgs.nixlore.dev>
In-Reply-To: <67203.patch.5c3baf3674f7@nixpkgs.nixlore.dev>
References: <67203@nixpkgs.nixlore.dev> <67203.patch.5c3baf3674f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67203#discussion_r326797324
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

I think this should be a separate argument. The `config` here doesn't have anything to do with a NixOS configuration. Something like

```nix
{ system ? builtins.currentSystem
, config ? {}
, pkgs ? import ../.. { inherit system config; }
, kernelPackages ? pkgs.linuxPackages_latest }: null
```
