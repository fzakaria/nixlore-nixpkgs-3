From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 17 Apr 2019 09:09:20 +0000
Message-ID: <58464.rc276147030@nixpkgs.nixlore.dev>
In-Reply-To: <58464.patch.f36ec610e603@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.patch.f36ec610e603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276147030
X-GitHub-Login: arianvp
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

We could use modules path here but I'm impartial about it. See previous comment
