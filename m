From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttyrec: fix build on Darwin
Date: Wed, 19 Jul 2017 19:49:19 +0000
Message-ID: <27500.rc128348369@nixpkgs.nixlore.dev>
In-Reply-To: <27500.patch.9b8dca00915b@nixpkgs.nixlore.dev>
References: <27500@nixpkgs.nixlore.dev> <27500.patch.9b8dca00915b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27500#discussion_r128348369
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttyrec/default.nix b/pkgs/tools/misc/ttyrec/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./clang-fixes.patch ];
>  
> -  makeFlags = [ "CFLAGS=-DSVR4" ]
> +  makeFlags = stdenv.lib.optional buildPlatform.isLinux "CFLAGS=-DSVR4"

Is this really a `buildPlatform` thing? cc @Ericson2314 who knows best 😄
