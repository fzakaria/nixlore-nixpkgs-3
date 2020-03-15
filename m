From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasper: delete from nixpkgs.
Date: Sun, 15 Mar 2020 02:35:45 +0000
Message-ID: <82564.rc392635734@nixpkgs.nixlore.dev>
In-Reply-To: <82564.rc392577783@nixpkgs.nixlore.dev>
References: <82564@nixpkgs.nixlore.dev> <82564.rc392577783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82564#discussion_r392635734
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -128622,10 +128622,9 @@ self: {
> [...]
>       }) {GraphicsMagick = null; inherit (pkgs) bzip2; freetype2 = null; 
> -         inherit (pkgs) jasper; inherit (pkgs) lcms; 
> -         inherit (pkgs) libjpeg; inherit (pkgs) libpng; 
> -         inherit (pkgs) libxml2; tiff = null; wmflite = null; 
> -         inherit (pkgs) zlib;};
> +         jasper = null; inherit (pkgs) lcms; inherit (pkgs) libjpeg; 
> +         inherit (pkgs) libpng; inherit (pkgs) libxml2; tiff = null; 
> +         wmflite = null; inherit (pkgs) zlib;};

@danderson In general we only change the `pkgs/development/haskell-modules/hackage-packages.nix` file in the `haskell-updates` branch, in order to avoid any merge conflicts when merging `haskell-updates` into `master`.

I'll defer to @peti as to whether or not this is okay to do here in this PR.
