From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Sun, 08 Apr 2018 20:39:46 +0000
Message-ID: <38147.rc179960580@nixpkgs.nixlore.dev>
In-Reply-To: <38147.rc179938276@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev> <38147.rc179938276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#discussion_r179960580
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11918,7 +11918,10 @@ in {
>    pika-pool = callPackage ../development/python-modules/pika-pool { };
>    platformio = callPackage ../development/python-modules/platformio { };
>  
> -  kmsxx = callPackage ../development/libraries/kmsxx { };
> +  kmsxx = callPackage ../development/libraries/kmsxx {
> +    # overrideCC isn't defined here, let's do without it
> +    stdenv = stdenv.override { allowedRequisites = null; cc = pkgs.gcc6; };

Thank you. I tried your second suggestion but did not get it to work (the package is built using cmake, not setuptools), so let's go with your first suggestion instead.
