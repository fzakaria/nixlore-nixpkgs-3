From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 05:52:35 +0000
Message-ID: <34645.rc166192918@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.4b6b83f159e1@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.4b6b83f159e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166192918
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -95,7 +107,7 @@ let
>  
>            # stdenv.glibc is used by GCC build to figure out the system-level
>            # /usr/include directory.
> -          inherit (prevStage) glibc;
> +          # inherit (prevStage) glibc;

Yay! `stdenv.glibc` is an awful attribute.
