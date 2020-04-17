From: "konstantinous" <konstantinous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 16:09:30 +0000
Message-ID: <70754.rc410323784@nixpkgs.nixlore.dev>
In-Reply-To: <70754.rc410044852@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.rc410044852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410323784
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accounts-qt/default.nix b/pkgs/development/libraries/accounts-qt/default.nix
> @@ -12,15 +12,20 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ glib libaccounts-glib qtbase ];
> -  nativeBuildInputs = [ doxygen pkgconfig qmake ];
> +  nativeBuildInputs = [ doxygen pkgconfig qmake graphviz ];
>  
> -  preConfigure = ''
> -    qmakeFlags="$qmakeFlags LIBDIR=$out/lib CMAKE_CONFIG_PATH=$out/lib/cmake"
> -  '';
> +#  preConfigure = ''

I removed commented lines created by me. Also I added a comment to explain why other lines were commented out. Who knows, maybe they are needed to build other packages.
