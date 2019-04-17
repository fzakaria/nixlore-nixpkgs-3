From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 17 Apr 2019 09:08:43 +0000
Message-ID: <58464.rc276146828@nixpkgs.nixlore.dev>
In-Reply-To: <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276146828
X-GitHub-Login: arianvp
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

The only reason I used modules path in my version is because I try to avoid `<Nixpkgs/` as that is not set in my environment (I don't use nix-channel). Not sure if it's worse or better than using relative paths or Nixpkgs paths.
