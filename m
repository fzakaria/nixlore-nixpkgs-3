From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GNU threading and Fortran libraries to MKL package
Date: Mon, 16 Dec 2019 10:42:01 +0000
Message-ID: <75526.rc358162548@nixpkgs.nixlore.dev>
In-Reply-To: <75526.patch.153597a3203e@nixpkgs.nixlore.dev>
References: <75526@nixpkgs.nixlore.dev> <75526.patch.153597a3203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75526#discussion_r358162548
X-GitHub-Login: markuskowa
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

What is the advantage of using rpm and cpio over using rpmextract?
