From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomseeker: fix build by using qt wrapper hook
Date: Tue, 11 Feb 2020 04:41:40 +0000
Message-ID: <79794.rc377443960@nixpkgs.nixlore.dev>
In-Reply-To: <79794.patch.4f868f6d36b2@nixpkgs.nixlore.dev>
References: <79794@nixpkgs.nixlore.dev> <79794.patch.4f868f6d36b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79794#discussion_r377443960
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/doomseeker/default.nix b/pkgs/applications/misc/doomseeker/default.nix
> @@ -19,9 +19,7 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang "-Wno-error=format-security";

Is there a way I can test with clang here to see if we should still pass in `stdenv.cc` explicitly just for the `isClang`?  I scanned through the manual but didn't see the clang stdenv documentation.

Dunno if we still need this.
