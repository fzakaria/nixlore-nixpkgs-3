From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Mon, 04 Mar 2019 21:22:02 +0000
Message-ID: <56423.rc262248014@nixpkgs.nixlore.dev>
In-Reply-To: <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262248014
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,70 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.unit;
> +
> +  configFile = builtins.toFile "unit.json" ''

In a recent PR you did, [I mentioned](https://github.com/NixOS/nixpkgs/pull/56280#discussion_r259626780) how you could use `builtins.toFile` if the file is constant. That wasn't entirely right, this should only be used if the file doesn't depend on any derivations (and can in fact only be used then).

Anyways, this is not the case here, the `config` option supplied by the user may very well depend on a derivation, so you should use `pkgs.writeText` instead here.
