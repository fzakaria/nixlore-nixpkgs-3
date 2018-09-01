From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Navit
Date: Sat, 01 Sep 2018 11:09:12 +0000
Message-ID: <45870.rc214510889@nixpkgs.nixlore.dev>
In-Reply-To: <45870.rc214499173@nixpkgs.nixlore.dev>
References: <45870@nixpkgs.nixlore.dev> <45870.rc214499173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45870#discussion_r214510889
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -68,10 +68,11 @@ stdenv.mkDerivation rec {
> [...]
> -  postFixup = ''
> -    for lib in $(find "$out/lib/navit/" -iname "*.so" ); do
> -      patchelf --set-rpath ${makeLibraryPath buildInputs} $lib
> -    done
> +  libPath = stdenv.lib.makeLibraryPath ([ stdenv.cc.libc ] ++ buildInputs );
> +  postFixup =
> +  ''
> +	  find "$out/lib" -type f -name "*.so" -exec patchelf --set-rpath $libPath {} \;

autoPatchelfHook doesn't fix glibc missing library.
