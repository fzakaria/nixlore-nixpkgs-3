From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixes several broken python packages for python-unstable
Date: Sun, 24 Feb 2019 23:47:56 +0000
Message-ID: <56312.rc259648622@nixpkgs.nixlore.dev>
In-Reply-To: <56312.rc259645847@nixpkgs.nixlore.dev>
References: <56312@nixpkgs.nixlore.dev> <56312.rc259645847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56312#discussion_r259648622
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -22,11 +22,16 @@ buildPythonPackage rec {
> [...]
> +  postPatch =  let
>      libc = if stdenv.isDarwin then "libc.dylib" else "libc.so.6";
>    in ''
> -    sed -i "s|_lgeos = load_dll('geos_c', fallbacks=.*)|_lgeos = load_dll('geos_c', fallbacks=['${geos}/lib/libgeos_c${stdenv.hostPlatform.extensions.sharedLibrary}'])|" shapely/geos.py
> -    sed -i "s|free = load_dll('c').free|free = load_dll('c', fallbacks=['${stdenv.cc.libc}/lib/${libc}']).free|" shapely/geos.py
> +    substituteInPlace shapely/geos.py \
> +      --replace "_lgeos = load_dll('geos_c', fallbacks=alt_paths)" "_lgeos = load_dll('geos_c', fallbacks=['${geos}/lib/libgeos_c${stdenv.hostPlatform.extensions.sharedLibrary}'])" \
> +      --replace "free = load_dll('c').free" "free = load_dll('c', fallbacks=['${stdenv.cc.libc}/lib/${libc}']).free"

I got rid of using load_dll and fallback.
