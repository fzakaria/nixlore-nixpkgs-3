From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 07:35:58 +0000
Message-ID: <70754.rc410044852@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.16d30c1e81da@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.16d30c1e81da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410044852
X-GitHub-Login: rnhmjoj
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

What's going on here? 
If these lines are not needed please remove them or add a comment to explain why they are commented out; maybe useful in a future update?
