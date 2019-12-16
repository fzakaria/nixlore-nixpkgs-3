From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GNU threading and Fortran libraries to MKL package
Date: Mon, 16 Dec 2019 10:48:25 +0000
Message-ID: <75526.rc358165703@nixpkgs.nixlore.dev>
In-Reply-To: <75526.rc358162548@nixpkgs.nixlore.dev>
References: <75526@nixpkgs.nixlore.dev> <75526.rc358162548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75526#discussion_r358165703
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -39,19 +39,36 @@ in stdenvNoCC.mkDerivation {
>      then
>        [ undmg darwin.cctools ]
>      else
> -      [ rpmextract ];
> +      [ rpm cpio ];

The `intel-mkl-core-${rpm-ver}.x86_64.rpm` package contains the `.pc` files and some static libraries. If I use `rpm2cpio` and pipe its output to `cpio` I can avoid unpacking the static libraries (and the corresponding `.pc` files) when `enableStatic` is `false`. Otherwise no advantage, it's actually more verbose...
