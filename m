From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Fix/clean up various ibus-engines
Date: Fri, 06 Dec 2019 02:32:47 +0000
Message-ID: <71442.rc354641961@nixpkgs.nixlore.dev>
In-Reply-To: <71442.patch.ed4ed5869aa3@nixpkgs.nixlore.dev>
References: <71442@nixpkgs.nixlore.dev> <71442.patch.ed4ed5869aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71442#discussion_r354641961
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/default.nix
> @@ -13,25 +24,40 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
>  
> -  nativeBuildInputs = [ python3Packages.wrapPython ];
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    gobject-introspection
> +

trail here
