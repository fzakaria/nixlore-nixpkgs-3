From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 05:56:43 +0000
Message-ID: <34645.rc166193299@nixpkgs.nixlore.dev>
In-Reply-To: <34645.r94226720@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.r94226720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166193299
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -117,7 +117,8 @@ let
>        # Utility flags to test the type of platform.
>        inherit (hostPlatform)
>          isDarwin isLinux isSunOS isHurd isCygwin isFreeBSD isOpenBSD
> -        isi686 isx86_64 is64bit isArm isAarch64 isMips isBigEndian;
> +        isi686 isx86_64 is64bit isArm isAarch64 isMips isBigEndian
> +        isMusl isGlibc;

I want to deprecate these in `18.03` to force people to think about cross. What do you think? If so, maybe we shouldn't add anymore here.
