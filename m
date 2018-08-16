From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Thu, 16 Aug 2018 18:39:35 +0000
Message-ID: <45013.rc210700515@nixpkgs.nixlore.dev>
In-Reply-To: <45013.rc210698374@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev> <45013.rc210698374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#discussion_r210700515
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9169,7 +9169,16 @@ with pkgs;
>  
>    ffcast = callPackage ../tools/X11/ffcast { };
>  
> -  fflas-ffpack = callPackage ../development/libraries/fflas-ffpack {};
> +  fflas-ffpack = callPackage ../development/libraries/fflas-ffpack {
> +    blas = if stdenv.isDarwin then {

Oh, a passthru attribute is exactly what we want. Didn't know about that!
