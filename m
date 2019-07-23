From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: Emacs 27 derivation
Date: Tue, 23 Jul 2019 23:48:42 +0000
Message-ID: <65300.rc306578816@nixpkgs.nixlore.dev>
In-Reply-To: <65300.patch.c24484cdc223@nixpkgs.nixlore.dev>
References: <65300@nixpkgs.nixlore.dev> <65300.patch.c24484cdc223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65300#discussion_r306578816
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17585,6 +17585,18 @@ in
> [...]
>  
> +  emacsHead = callPackage ../applications/editors/emacs/head.nix {
> +    # use override to enable additional features
> +    libXaw = xorg.libXaw;
> +    Xaw3d = null;
> +    gconf = null;
> +    alsaLib = null;
> +    imagemagick = null;

We don't support ImageMagick?
