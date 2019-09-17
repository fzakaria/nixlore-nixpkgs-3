From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 17 Sep 2019 22:57:25 +0000
Message-ID: <66978.rc325420608@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc325405233@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc325405233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r325420608
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-image.nix b/nixos/modules/virtualisation/digital-ocean-image.nix
> @@ -0,0 +1,65 @@
> [...]
> +      '';
> +    };
> +
> +    virtualisation.digitalOceanImage.compressionMethod = mkOption {
> +      type = types.enum [ "gzip" "bzip2" ];
> +      default = "gzip";
> +      description = ''
> +        Disk image compression method.

I see, maybe you could mention this in the description, along with which format is better for what
