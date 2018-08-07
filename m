From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Tue, 07 Aug 2018 15:41:13 +0000
Message-ID: <44621.rc208282413@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc208273514@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc208273514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r208282413
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -71,7 +71,9 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkgconfig perl python gettext ];
>  
> -  propagatedBuildInputs = [ zlib libffi gettext libiconv ];
> +  propagatedNativeBuildInputs = [ gettext ];

Because you put it in `propagatedNativeBuildInputs` it will apply to `glib` as well.
