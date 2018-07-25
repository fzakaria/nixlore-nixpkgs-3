From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] POWER9 architecture support : Add initial support to create a powerpc64le boostrap
Date: Wed, 25 Jul 2018 15:06:56 +0000
Message-ID: <44092.rc205147252@nixpkgs.nixlore.dev>
In-Reply-To: <44092.patch.9fed3f64811d@nixpkgs.nixlore.dev>
References: <44092@nixpkgs.nixlore.dev> <44092.patch.9fed3f64811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44092#discussion_r205147252
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -122,7 +122,7 @@ let
>        # Utility flags to test the type of platform.
>        inherit (hostPlatform)
>          isDarwin isLinux isSunOS isHurd isCygwin isFreeBSD isOpenBSD
> -        isi686 isx86_64 is64bit isAarch32 isAarch64 isMips isBigEndian;
> +        isi686 isx86_64 is64bit isArm isAarch64 isMips isBigEndian isppc64le;

Looks like an `isArm` snuck back in there? Please switch back to `isAarch32`.
