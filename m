From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rofi-calc: init at 1.6
Date: Sun, 22 Mar 2020 19:59:25 +0000
Message-ID: <83136.rc396134565@nixpkgs.nixlore.dev>
In-Reply-To: <83136.patch.573392f743f2@nixpkgs.nixlore.dev>
References: <83136@nixpkgs.nixlore.dev> <83136.patch.573392f743f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83136#discussion_r396134565
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/wrapper.nix b/pkgs/applications/misc/rofi/wrapper.nix
> @@ -13,11 +13,20 @@ stdenv.mkDerivation {
> [...]
> +    done
>  
>      rm $out/bin/rofi
>      makeWrapper ${rofi-unwrapped}/bin/rofi $out/bin/rofi \
>        --prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share \
> -      ${if theme != null then ''--add-flags "-theme ${theme}"'' else ""}
> +      ${if theme != null then ''--add-flags "-theme ${theme}"'' else ""} \
> +      ${if builtins.length plugins != 0 then ''--add-flags "-plugin-path $out/lib/rofi"'' else ""}

It's IMHO simpler to use `${lib.optionalString (condition) "string"}` here.
