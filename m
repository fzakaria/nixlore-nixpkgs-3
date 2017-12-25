From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 4.14.8 -> 4.14.9
Date: Mon, 25 Dec 2017 20:03:27 +0000
Message-ID: <33049.rc158653927@nixpkgs.nixlore.dev>
In-Reply-To: <33049.patch.63e3eae02f73@nixpkgs.nixlore.dev>
References: <33049@nixpkgs.nixlore.dev> <33049.patch.63e3eae02f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33049#discussion_r158653927
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -243,7 +243,7 @@ stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKe
>  
>    nativeBuildInputs = [ perl bc nettools openssl gmp libmpc mpfr ]
>        ++ optional (stdenv.platform.kernelTarget == "uImage") ubootTools
> -      ++ optional (stdenv.lib.versionAtLeast version "4.15") libelf
> +      ++ optional (stdenv.lib.versionAtLeast version "4.14") libelf

Why do you change this?
