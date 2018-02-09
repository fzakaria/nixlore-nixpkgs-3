From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Fri, 09 Feb 2018 09:44:39 +0000
Message-ID: <34645.rc167180785@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.f146a3c31661@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.f146a3c31661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r167180785
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
> @@ -74,7 +74,11 @@ let version = "5.5.0";
>  
>        # This could be applied unconditionally but I don't want to cause a full
>        # Linux rebuild.
> -      ++ optional stdenv.cc.isClang ./libcxx38-and-above.patch;
> +      ++ optional stdenv.cc.isClang ./libcxx38-and-above.patch
> +      ++ optional stdenv.hostPlatform.isMusl (fetchpatch {
> +        url = "https://raw.githubusercontent.com/richfelker/musl-cross-make/master/patches/gcc-5.3.0/0001-musl.diff";

Better to use a commit hash here, just to be sure.
