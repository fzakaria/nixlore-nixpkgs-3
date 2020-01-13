From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Mon, 13 Jan 2020 17:19:48 +0000
Message-ID: <75561.rc365926153@nixpkgs.nixlore.dev>
In-Reply-To: <75561.patch.38e6c845dcaf@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev> <75561.patch.38e6c845dcaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#discussion_r365926153
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    xorg.libXtst
> +    xorg.libXi
> +  ];
> +  multiPkgs = pkgs: with pkgs; let
> +    # This seems ugly - can we override `libpng = libpng12` for all `pkgs`?
> +    freetype = pkgs.freetype.override { libpng = libpng12; };
> +    fontconfig = pkgs.fontconfig.override { inherit freetype; };
> +    libXft = pkgs.xorg.libXft.override { inherit freetype fontconfig; };

I think it is possible to apply overlays with `overrideScope`. I do not have concrete code to do that though.
