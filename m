From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomseeker: fix build by using qt wrapper hook
Date: Tue, 11 Feb 2020 12:49:43 +0000
Message-ID: <79794.rc377613516@nixpkgs.nixlore.dev>
In-Reply-To: <79794.rc377443960@nixpkgs.nixlore.dev>
References: <79794@nixpkgs.nixlore.dev> <79794.rc377443960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79794#discussion_r377613516
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/doomseeker/default.nix b/pkgs/applications/misc/doomseeker/default.nix
> @@ -19,9 +19,7 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang "-Wno-error=format-security";

The warning is triggered in macos related code, so it should be enough to s/stdenv.cc.isClang/stdenv.isDarwin/
