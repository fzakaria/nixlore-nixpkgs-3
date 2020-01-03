From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: add as python module
Date: Fri, 03 Jan 2020 20:19:49 +0000
Message-ID: <76898.rc362947901@nixpkgs.nixlore.dev>
In-Reply-To: <76898.patch.4097ffcc29e9@nixpkgs.nixlore.dev>
References: <76898@nixpkgs.nixlore.dev> <76898.patch.4097ffcc29e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76898#discussion_r362947901
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
> @@ -24,12 +25,12 @@ in stdenv.mkDerivation {
>    };
>  
>    nativeBuildInputs = [ cmake makeWrapper pkgconfig ];
> -  buildInputs = [ libusb ncurses numpy python swig2 ];
> +  buildInputs = [ libusb ncurses ]
> +    ++ lib.optionals usePython (with python.pkgs; [ numpy python swig2 ]);

~Avoid using withPackages when bindings are provided in `python-packages.nix`, unless you know for sure they won't retain a dependency on that build-time environment.~

Nevermind, I read incorrectly!
