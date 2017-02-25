From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: fix build on macOS
Date: Sat, 25 Feb 2017 21:50:05 +0000
Message-ID: <22848.rc103089362@nixpkgs.nixlore.dev>
In-Reply-To: <22848.patch.d1a9f2e8be96@nixpkgs.nixlore.dev>
References: <22848@nixpkgs.nixlore.dev> <22848.patch.d1a9f2e8be96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22848#discussion_r103089362
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -30,6 +30,9 @@ stdenv.mkDerivation rec {
>    NIX_CFLAGS_COMPILE =
>      with stdenv; lib.optional (system == "i686-linux") "-D_FILE_OFFSET_BITS=64";
>  
> +  AM_CXXFLAGS =
> +    with stdenv; lib.optional (isDarwin) "-D_POSIX_C_SOURCE=200809L";

Does this have to be conditional or will this get propagated to dependencies? The `with` is also a bit overkill IMHO.
