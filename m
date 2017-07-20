From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttyrec: fix build on Darwin
Date: Thu, 20 Jul 2017 17:07:10 +0000
Message-ID: <27500.rc128574554@nixpkgs.nixlore.dev>
In-Reply-To: <27500.rc128348369@nixpkgs.nixlore.dev>
References: <27500@nixpkgs.nixlore.dev> <27500.rc128348369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27500#discussion_r128574554
X-GitHub-Login: therealpxc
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

Sorry I mixed this up, guys. I'll reread the docs before the next time I try to use it.
