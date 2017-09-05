From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.geopandas: init at 0.3.0
Date: Tue, 05 Sep 2017 07:06:45 +0000
Message-ID: <28953.rc136908578@nixpkgs.nixlore.dev>
In-Reply-To: <28953.patch.85011d70845f@nixpkgs.nixlore.dev>
References: <28953@nixpkgs.nixlore.dev> <28953.patch.85011d70845f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28953#discussion_r136908578
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21672,8 +21682,11 @@ in {
> [...]
>      '';
>  
> -    patchPhase = ''
> -      sed -i "s|_lgeos = load_dll('geos_c', fallbacks=.*)|_lgeos = load_dll('geos_c', fallbacks=['${pkgs.geos}/lib/libgeos_c.so'])|" shapely/geos.py
> +    patchPhase = let
> +      libc = if stdenv.isDarwin then "libc.dylib" else "libc.so.6";
> +    in ''
> +      sed -i "s|_lgeos = load_dll('geos_c', fallbacks=.*)|_lgeos = load_dll('geos_c', fallbacks=['${pkgs.geos}/lib/libgeos_c.${sharedLibraryExtension}'])|" shapely/geos.py

Probably a dot too much: '/nix/store/k15091bkbbvfhjjcmi7pggs4c212gkfh-geos-3.6.1/lib/libgeos_c..so'

```diff
- sed -i "s|_lgeos = load_dll('geos_c', fallbacks=.*)|_lgeos = load_dll('geos_c', fallbacks=['${pkgs.geos}/lib/libgeos_c.${sharedLibraryExtension}'])|" shapely/geos.py
+ sed -i "s|_lgeos = load_dll('geos_c', fallbacks=.*)|_lgeos = load_dll('geos_c', fallbacks=['${pkgs.geos}/lib/libgeos_c${sharedLibraryExtension}'])|" shapely/geos.py
```
