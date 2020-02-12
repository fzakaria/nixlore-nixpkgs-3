From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomseeker: fix build by using qt wrapper hook
Date: Wed, 12 Feb 2020 01:05:03 +0000
Message-ID: <79794.rc377989809@nixpkgs.nixlore.dev>
In-Reply-To: <79794.rc377443960@nixpkgs.nixlore.dev>
References: <79794@nixpkgs.nixlore.dev> <79794.rc377443960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79794#discussion_r377989809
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

My motivation was wondering if there was some equivalent to `pkgsStatic.doomseeker` that I could try at the cmdline.  My first instinct when seeing these things is to wonder if the opt-out is bitrotted and no longer needed thanks to a version upgrade at some point.  

In this case, it looks like ofborg has confirmed this is still needed.  I'll do it properly by looking at the isClang attr of cc rather than replacing it with isDarwin.
