From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 17 Sep 2019 22:52:20 +0000
Message-ID: <66978.rc325419417@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc325405233@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc325405233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r325419417
X-GitHub-Login: arcnmx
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

These are just the two compression formats that DO supports (unfortunately nothing better than bz2 is available). You're charged monthly for the size of the images stored in your DO account, so the tradeoff of using slower compression saves money as well as upload time.
