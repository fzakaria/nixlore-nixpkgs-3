From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: add an option to install the C source
Date: Tue, 27 Sep 2016 08:09:01 +0000
Message-ID: <18985.rc80639693@nixpkgs.nixlore.dev>
In-Reply-To: <18985.patch.7e7d588ca936@nixpkgs.nixlore.dev>
References: <18985@nixpkgs.nixlore.dev> <18985.patch.7e7d588ca936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18985#discussion_r80639693
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -31,7 +32,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0cwgyiyymnx4xdg99dm2drfxcyhy2jmyf0rkr9fwj9mwwf77kwhr";
>    };
>  
> -  patches = lib.optional stdenv.isDarwin ./at-fdcwd.patch;
> +  patches = lib.optional stdenv.isDarwin ./at-fdcwd.patch
> +    ++ lib.optional withCsrc ./install-C-src.patch;

Inline patches are frowned upon. And in this case it's not worth it, just do the same thing somewhere in `postInstall`.
