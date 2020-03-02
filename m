From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glimpse: init at 0.1.2
Date: Mon, 02 Mar 2020 22:46:56 +0000
Message-ID: <81563.rc386697734@nixpkgs.nixlore.dev>
In-Reply-To: <81563.rc386695419@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev> <81563.rc386695419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563#discussion_r386697734
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation {
>    ] ++ stdenv.lib.optional withGimpPlugin "--with-gimp";
>  
>    postInstall = stdenv.lib.optionalString withGimpPlugin ''
> -    moveToOutput "lib/gimp" "$gimpPlugin"
> +    moveToOutput ${gimp.targetPluginDir} "$gimpPlugin"

sure
