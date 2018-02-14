From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLinux: add overrides for modules
Date: Wed, 14 Feb 2018 03:18:19 +0000
Message-ID: <34672.rc168068852@nixpkgs.nixlore.dev>
In-Reply-To: <34672.patch.3ccc65a36cbb@nixpkgs.nixlore.dev>
References: <34672@nixpkgs.nixlore.dev> <34672.patch.3ccc65a36cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34672#discussion_r168068852
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -1,13 +1,11 @@
> [...]
> -, utillinux
> -, writeTextFile, ubootTools
>  , callPackage
>  , overrideCC, gcc7
> +, perl
>  }:
>  
> -{ stdenv, buildPackages, perl, buildLinux

I moved the perl into the other set because I don't think people override it and if so it makes more sense in the callPackage call.
