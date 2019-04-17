From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 17 Apr 2019 12:56:00 +0000
Message-ID: <58464.rc276225747@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc276146828@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc276146828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276225747
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,153 @@
> +{ config, pkgs, lib, modulesPath, ... }:
> +with lib;
> +{
> +  imports = [
> +    (modulesPath + "/profiles/qemu-guest.nix")

I think it is better, because it will work just fine if you are building from a channel, but if you are building NixOS from a custom package set or git checkout, especially via the `nixos` attribute in pkgs/top-level/all-packages.nix, it will do the right thing even without a nixpkgs element in NIX_PATH
