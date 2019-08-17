From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sat, 17 Aug 2019 16:06:16 +0000
Message-ID: <66762.rc314951691@nixpkgs.nixlore.dev>
In-Reply-To: <66762.patch.100eae3b77f7@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev> <66762.patch.100eae3b77f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#discussion_r314951691
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -134,8 +134,11 @@ in with passthru; stdenv.mkDerivation {
> [...]
>      "--with-system-expat"
>      "--with-system-ffi"
> +  ]
> +  ++ optionals (openssl != null) [
>      "--with-openssl=${openssl.dev}"
> -  ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +  ]
> +  ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

please do not include unnecessary changes
