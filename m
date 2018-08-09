From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Thu, 09 Aug 2018 18:00:48 +0000
Message-ID: <44621.rc209024906@nixpkgs.nixlore.dev>
In-Reply-To: <44621@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r209024906
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -69,9 +69,11 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libelf setupHook pcre ]
>      ++ optionals stdenv.isLinux [ utillinuxMinimal ]; # for libmount
>  
> -  nativeBuildInputs = [ pkgconfig perl python gettext ];
> +  nativeBuildInputs = [ pkgconfig perl python ];
>  
> -  propagatedBuildInputs = [ zlib libffi gettext libiconv ];
> +  propagatedNativeBuildInputs = [ gettext ];

This doesn't look right. gettext is definitely a propagated build input. Dependents of glib will use it as a build input, not a native build input, so you won't get the propagated gettext when it's listed native here. I think the old thing was correct. Was there an issue with the previous thing?
