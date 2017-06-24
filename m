From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 24 Jun 2017 09:40:32 +0000
Message-ID: <26805.rc123874423@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r123874423
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -47,36 +38,37 @@ stdenv.mkDerivation rec {
> [...]
> +  installFlags = stdenv.lib.optionals (stdenv.cross.libc == "msvcrt") [
> +    "BINARY_PATH=$(out)/bin"
> +    "INCLUDE_PATH=$(dev)/include"
> +    "LIBRARY_PATH=$(out)/lib"
> +  ];
> +
> +  makeFlags = [
> +    "PREFIX=${stdenv.cross.config}-"

Shouldn't this be ```PREFIX=${hostPlatform.config}-```? (Or at least not ```stdenv.cross ...```?)
