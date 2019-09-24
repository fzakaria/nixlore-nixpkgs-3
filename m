From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breeze-plymouth: allow usage of custom logo
Date: Tue, 24 Sep 2019 17:42:29 +0000
Message-ID: <69357.rc327747531@nixpkgs.nixlore.dev>
In-Reply-To: <69357.patch.001b42db7f18@nixpkgs.nixlore.dev>
References: <69357@nixpkgs.nixlore.dev> <69357.patch.001b42db7f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69357#discussion_r327747531
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/breeze-plymouth/default.nix b/pkgs/desktops/plasma-5/breeze-plymouth/default.nix
> @@ -8,37 +8,40 @@
> [...]
> +  '' + lib.optionalString (logoFile != null) ''
> +      cp ${logoFile} breeze/images/${logoName}.logo.png
>  
>        # conversion for 16bit taken from the breeze-plymouth readme
> -      convert ${nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake.png -alpha Background -background "#000000" -fill "#000000" -flatten tmp.png
> -      pngtopnm tmp.png | pnmquant 16 | pnmtopng > breeze/images/16bit/${logoName}.logo.png
> +      convert ${logoFile} -alpha Background -background "#000000" -fill "#000000" -flatten tmp.png
> +      pngtopnm tmp.png | pnmquant 16 | pnmtopng > ${logoName}.logo.png

The output of this doesn't look like it's in the right place.
