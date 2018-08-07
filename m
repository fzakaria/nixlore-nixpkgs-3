From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Tue, 07 Aug 2018 16:26:43 +0000
Message-ID: <44621.rc208298605@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc208273514@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc208273514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r208298605
X-GitHub-Login: ElvishJerricco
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

Ah, of course. Misread the first comment
