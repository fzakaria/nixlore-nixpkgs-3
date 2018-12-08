From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootle: hicolor-icon-theme dep, clear cache
Date: Sat, 08 Dec 2018 18:31:12 +0000
Message-ID: <51714.rc240012645@nixpkgs.nixlore.dev>
In-Reply-To: <51714.rc240007812@nixpkgs.nixlore.dev>
References: <51714@nixpkgs.nixlore.dev> <51714.rc240007812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51714#discussion_r240012645
X-GitHub-Login: Mic92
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

gobjectIntrospection too unless it is used at build-time only
