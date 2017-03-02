From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Thu, 02 Mar 2017 07:45:19 +0000
Message-ID: <23199.rc103866460@nixpkgs.nixlore.dev>
In-Reply-To: <23199.patch.39c638267278@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev> <23199.patch.39c638267278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#discussion_r103866460
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -105,7 +105,7 @@ in stdenv.mkDerivation (rec {
>      "RANLIB=${stdenv.binutilsCross}/bin/${cross.config}-ranlib"
>      "--target=${cross.config}"
>      "--enable-bootstrap-with-devel-snapshot"
> -  ];
> +  ] ++ (lib.optional ("${cross.config}" == "aarch64-apple-darwin14") "--disable-large-address-space");

It's a minor detail, but I tend to prefer using `stdenv.lib` over expecting `lib` as an explicit argument. Makes no difference in practice, though, just my 2 cents.
