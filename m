From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: enable working, fix fixable, disable broken tests
Date: Thu, 09 Aug 2018 17:49:35 +0000
Message-ID: <44825.rc209021195@nixpkgs.nixlore.dev>
In-Reply-To: <44825.patch.ee90a2d89380@nixpkgs.nixlore.dev>
References: <44825@nixpkgs.nixlore.dev> <44825.patch.ee90a2d89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44825#discussion_r209021195
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
> @@ -26,9 +25,7 @@ in stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = [ zlib ];
>  
> -  # it's hard to cross-run tests and some check programs didn't compile anyway
> -  makeFlags = stdenv.lib.optional (!doCheck) "check_PROGRAMS=";

This might still be needed when stdenv.hostPlatform /= stdenv.buildPlatform;
