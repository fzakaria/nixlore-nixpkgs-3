From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: fix build with new Darwin stdenv
Date: Tue, 21 May 2019 02:19:16 +0000
Message-ID: <61733.rc285829589@nixpkgs.nixlore.dev>
In-Reply-To: <61733.rc285814353@nixpkgs.nixlore.dev>
References: <61733@nixpkgs.nixlore.dev> <61733.rc285814353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61733#discussion_r285829589
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
> @@ -27,7 +27,14 @@ in stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  patches = ./zenmap.patch;
> +  patches = [ ./zenmap.patch ]
> +    ++ optional stdenv.cc.isClang (
> +      # https://github.com/nmap/nmap/pull/1363
> +      fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/nmap/nmap/pull/1363.diff";

Good catch, updated.
