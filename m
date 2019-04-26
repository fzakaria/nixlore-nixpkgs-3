From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: 3.5.3 -> 3.6.0
Date: Fri, 26 Apr 2019 20:11:22 +0000
Message-ID: <60273.rc279088393@nixpkgs.nixlore.dev>
In-Reply-To: <60273.patch.b5554a7fa068@nixpkgs.nixlore.dev>
References: <60273@nixpkgs.nixlore.dev> <60273.patch.b5554a7fa068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60273#discussion_r279088393
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -25,7 +25,10 @@ stdenv.mkDerivation rec {
>      ++ stdenv.lib.optionals stdenv.isDarwin [ Cocoa Foundation libobjc libcxx ]
>      ++ stdenv.lib.optional javaSupport jdk;
>  
> -  patches = [ ./no-usr-local-search-paths.patch ];
> +  patches = [
> +    ./no-usr-local-search-paths.patch
> +    ./isSymmetric-is-not-S4-generic-without-Matrix.patch

Can we download that patch from somewhere (i.e. via `fetchpatch`) instead of checking it into the Nixpkgs repository?
