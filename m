From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttyrec: fix build on Darwin
Date: Thu, 20 Jul 2017 16:58:45 +0000
Message-ID: <27500.rc128572611@nixpkgs.nixlore.dev>
In-Reply-To: <27500.rc128348369@nixpkgs.nixlore.dev>
References: <27500@nixpkgs.nixlore.dev> <27500.rc128348369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27500#discussion_r128572611
X-GitHub-Login: Ericson2314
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

When in doubt, `hostPlatform`. We can't really test to prove until I get more cross stuff working, but yeah let's change it.
