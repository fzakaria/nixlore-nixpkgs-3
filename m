From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GNU threading and Fortran libraries to MKL package
Date: Thu, 19 Dec 2019 04:52:45 +0000
Message-ID: <75526.rc359686260@nixpkgs.nixlore.dev>
In-Reply-To: <75526.rc358162548@nixpkgs.nixlore.dev>
References: <75526@nixpkgs.nixlore.dev> <75526.rc358162548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75526#discussion_r359686260
X-GitHub-Login: bhipple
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

At first glance, it would seem simpler/cleaner to leave the `rpmextract`, and instead put the whitelisting of pcfiles in the `installPhase`.  

There's already a glob on the find to find the pcfiles, so we just have to change the glob there to make it vary based on whether you have static libs enabled.
