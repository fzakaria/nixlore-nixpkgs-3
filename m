From: "mtetreault" <mtetreault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breeze-plymouth: allow usage of custom logo
Date: Thu, 26 Sep 2019 14:02:52 +0000
Message-ID: <69357.rc328630888@nixpkgs.nixlore.dev>
In-Reply-To: <69357.rc328618385@nixpkgs.nixlore.dev>
References: <69357@nixpkgs.nixlore.dev> <69357.rc328618385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69357#discussion_r328630888
X-GitHub-Login: mtetreault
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

Not sure, if it would be better to simply force the logoName when a logoFile is supplied. A user should be able to supply only one logo anyway. Unless I am missing something.
