From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: add as python module
Date: Fri, 03 Jan 2020 22:12:53 +0000
Message-ID: <76898.rc362978594@nixpkgs.nixlore.dev>
In-Reply-To: <76898.rc362947901@nixpkgs.nixlore.dev>
References: <76898@nixpkgs.nixlore.dev> <76898.rc362947901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76898#discussion_r362978594
X-GitHub-Login: markuskowa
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

I put numpy in `propagatedBuildInputs`. That should be cleaner now.
