From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breeze-plymouth: allow usage of custom logo
Date: Thu, 26 Sep 2019 13:39:51 +0000
Message-ID: <69357.rc328618385@nixpkgs.nixlore.dev>
In-Reply-To: <69357.patch.001b42db7f18@nixpkgs.nixlore.dev>
References: <69357@nixpkgs.nixlore.dev> <69357.patch.001b42db7f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69357#discussion_r328618385
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/breeze-plymouth/default.nix b/pkgs/desktops/plasma-5/breeze-plymouth/default.nix
> @@ -8,37 +8,40 @@
> [...]
> +  ;
> +  
>    postPatch = ''
>        substituteInPlace cmake/FindPlymouth.cmake --subst-var out
> -  '' + lib.optionalString nixosBranding ''
> -      cp ${nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake.png breeze/images/${logoName}.logo.png
> +  '' + lib.optionalString (logoFile != null) ''
> +      cp ${logoFile} breeze/images/${logoName}.logo.png

Final nit: given that you use `logoFile` and `logoName` together you might want to assert that `logoFile != null <=> logoName != null`.
