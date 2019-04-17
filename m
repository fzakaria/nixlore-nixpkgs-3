From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 17 Apr 2019 12:56:39 +0000
Message-ID: <58464.rc276226001@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc276147030@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc276147030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276226001
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-image.nix b/nixos/modules/virtualisation/digital-ocean-image.nix
> @@ -0,0 +1,58 @@
> [...]
> +with lib;
> +let
> +  cfg = config.virtualisation.digitalOceanImage;
> +  defaultConfigFile = pkgs.writeText "configuration.nix" ''
> +    { ... }:
> +    {
> +      imports = [
> +        <nixpkgs/nixos/modules/virtualisation/digital-ocean-image.nix>

Fixed to use modulesPath as I do think it is better (ref above)
