From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootle: hicolor-icon-theme dep, clear cache
Date: Sat, 08 Dec 2018 15:25:55 +0000
Message-ID: <51714.rc240007812@nixpkgs.nixlore.dev>
In-Reply-To: <51714.patch.9947cda5c3a1@nixpkgs.nixlore.dev>
References: <51714@nixpkgs.nixlore.dev> <51714.patch.9947cda5c3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51714#discussion_r240007812
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tootle/default.nix b/pkgs/applications/misc/tootle/default.nix
> @@ -18,7 +18,10 @@ in stdenv.mkDerivation rec {
>      sha256 = "1z3wyx316nns6gi7vlvcfmalhvxncmvcmmlgclbv6b6hwl5x2ysi";
>    };
>  
> -  nativeBuildInputs = [ meson ninja pkgconfig python3 vala gobjectIntrospection wrapGAppsHook ];
> +  nativeBuildInputs = [
> +    meson ninja pkgconfig
> +    python3 vala gobjectIntrospection
> +    wrapGAppsHook hicolor-icon-theme ];

Shouldn't hicolor-icon-theme be in `buildInputs`?
