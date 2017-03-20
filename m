From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypi2nix: add python3packages.setuptool buildinput
Date: Mon, 20 Mar 2017 12:56:41 +0000
Message-ID: <24117.rc106893125@nixpkgs.nixlore.dev>
In-Reply-To: <24117.patch.b69bbcdf146f@nixpkgs.nixlore.dev>
References: <24117@nixpkgs.nixlore.dev> <24117.patch.b69bbcdf146f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24117#discussion_r106893125
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pypi2nix/default.nix b/pkgs/development/tools/pypi2nix/default.nix
> @@ -27,7 +27,7 @@ in stdenv.mkDerivation rec {
>      click
>      requests
>    ];
> -  buildInputs = [ python zip makeWrapper nix.out nix-prefetch-scripts ];
> +  buildInputs = [ python zip makeWrapper nix.out nix-prefetch-scripts python3Packages.setuptools ];

use `python.pkgs.setuptools` to guarantee the correct version of `setuptools` is used.
