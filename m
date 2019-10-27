From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Sun, 27 Oct 2019 17:13:37 +0000
Message-ID: <66978.rc339353656@nixpkgs.nixlore.dev>
In-Reply-To: <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r339353656
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-image.nix b/nixos/modules/virtualisation/digital-ocean-image.nix
> @@ -0,0 +1,68 @@
> [...]
> +    virtualisation.digitalOceanImage.configFile = mkOption {
> +      type = with types; nullOr path;
> +      default = null;
> +      description = ''
> +        A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
> +        and be used when switching to a new configuration.
> +        If set to `null`, a default configuration is used that imports
> +        `(modulesPath + "/virtualisation/digital-ocean-config.nix")`.

This needs to use the xml syntax `<literal>...</literal>`, same for other option descriptions
