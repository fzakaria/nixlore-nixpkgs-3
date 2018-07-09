From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix darwin build
Date: Mon, 09 Jul 2018 21:12:06 +0000
Message-ID: <42894.rc201148601@nixpkgs.nixlore.dev>
In-Reply-To: <42894.rc199644655@nixpkgs.nixlore.dev>
References: <42894@nixpkgs.nixlore.dev> <42894.rc199644655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42894#discussion_r201148601
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.7/default.nix b/pkgs/development/interpreters/python/cpython/3.7/default.nix
> @@ -63,6 +63,12 @@ in stdenv.mkDerivation {
>  
>    patches = [
>      ./no-ldconfig.patch
> +
> +    # Fixes darwin build.
> +    (fetchpatch {
> +      url = https://github.com/LnL7/cpython/commit/6750bb7abfb13775e1bae3143099ead4dea68d6a.patch;

Updated to use @orivej's patch, since that's most likely to get accepted upstream.
