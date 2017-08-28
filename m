From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clementine: fix build with gcc6
Date: Mon, 28 Aug 2017 11:27:03 +0000
Message-ID: <28634.rc135500791@nixpkgs.nixlore.dev>
In-Reply-To: <28634.rc135498607@nixpkgs.nixlore.dev>
References: <28634@nixpkgs.nixlore.dev> <28634.rc135498607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28634#discussion_r135500791
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/projectm/default.nix b/pkgs/applications/audio/projectm/default.nix
> @@ -24,7 +24,13 @@ stdenv.mkDerivation {
>      sha256 = "1vh6jk68a0jdb6qwppb6f8cbgmhnv2ba3bcavzfd6sq06gq08cji";
>    };
>  
> +  patch_gcc6 = fetchurl {

I can not use `patches` because this patch needs to be applied in `./src/libprojectM`, not in the top level directory.

I have changed `fetchurl` to `fetchpatch`. Should we use `fetchpatch` for patches even when its `filterdiff` functionality is not necessary and `fetchurl` is fine?
