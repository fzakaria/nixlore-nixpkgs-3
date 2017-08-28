From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clementine: fix build with gcc6
Date: Mon, 28 Aug 2017 11:12:28 +0000
Message-ID: <28634.rc135498607@nixpkgs.nixlore.dev>
In-Reply-To: <28634.patch.8991610fbcdb@nixpkgs.nixlore.dev>
References: <28634@nixpkgs.nixlore.dev> <28634.patch.8991610fbcdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28634#discussion_r135498607
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/projectm/default.nix b/pkgs/applications/audio/projectm/default.nix
> @@ -24,7 +24,13 @@ stdenv.mkDerivation {
>      sha256 = "1vh6jk68a0jdb6qwppb6f8cbgmhnv2ba3bcavzfd6sq06gq08cji";
>    };
>  
> +  patch_gcc6 = fetchurl {

Could you use `patches = [ ... ]`? It needs changing `patchPhase` -> `postPatch`

Also please use `fetchpatch`
