From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ledger: init
Date: Sun, 17 Feb 2019 00:01:40 +0000
Message-ID: <55741.rc257482349@nixpkgs.nixlore.dev>
In-Reply-To: <55741.rc257482202@nixpkgs.nixlore.dev>
References: <55741@nixpkgs.nixlore.dev> <55741.rc257482202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55741#discussion_r257482349
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ledger.nix b/nixos/modules/hardware/ledger.nix
> @@ -0,0 +1,46 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.hardware.ledger;
> +
> +  udevRules = pkgs.stdenv.mkDerivation {

Ahh realized this was done in the [previous pr](https://github.com/NixOS/nixpkgs/pull/39950/files#diff-e1d434c7cc9829ac6eedb7781b49a403).
