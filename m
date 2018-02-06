From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 14:00:28 +0000
Message-ID: <34645.rc166307187@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc166193299@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc166193299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166307187
X-GitHub-Login: dtzWill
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

Works for me! I'll make a pass removing these.  I do like having "isMusl" and "isGlibc"-- they're less error-prone than `libc == "stringvalue"`.  But accessing them from the appropriate platform (`hostPlatform`) sounds good to me.
