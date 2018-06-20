From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RcppEigen: fix Darwin build
Date: Wed, 20 Jun 2018 01:49:36 +0000
Message-ID: <42289.rc196628040@nixpkgs.nixlore.dev>
In-Reply-To: <42289.patch.dada18527a96@nixpkgs.nixlore.dev>
References: <42289@nixpkgs.nixlore.dev> <42289.patch.dada18527a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42289#discussion_r196628040
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -397,6 +397,7 @@ let
>      RPushbullet = [ pkgs.which ];
>      qtpaint = [ pkgs.cmake ];
>      qtbase = [ pkgs.cmake pkgs.perl ];
> +    RcppEigen = lib.optionals stdenv.isDarwin [ pkgs.libiconv ];

Unless you are trying to avoid a mass rebuild, I would recommend getting rid of the conditional. libiconv is set up to  give you the right version.
