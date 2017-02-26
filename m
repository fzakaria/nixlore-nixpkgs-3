From: "loskutov" <loskutov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: fix build on macOS
Date: Sun, 26 Feb 2017 00:37:13 +0000
Message-ID: <22848.rc103092335@nixpkgs.nixlore.dev>
In-Reply-To: <22848.rc103089362@nixpkgs.nixlore.dev>
References: <22848@nixpkgs.nixlore.dev> <22848.rc103089362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22848#discussion_r103092335
X-GitHub-Login: loskutov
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

`with` usage follows the pattern of the previous line; as for being conditional, I’m not sure: on one hand, it looks like `strdup` is only specified to be defined if one of the several macros is defined; on the other hand—it used to work, so why fix what’s not broken on other platforms?
