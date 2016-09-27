From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: add an option to install the C source
Date: Tue, 27 Sep 2016 09:51:34 +0000
Message-ID: <18985.rc80656881@nixpkgs.nixlore.dev>
In-Reply-To: <18985.rc80639693@nixpkgs.nixlore.dev>
References: <18985@nixpkgs.nixlore.dev> <18985.rc80639693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18985#discussion_r80656881
X-GitHub-Login: dudebout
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

@binarin, thanks for pointing this out. Is this documented somewhere or just general knowledge? Happy to change it.

The main advantage of doing it in the Makefile is to have access to the version number. I debated whether it was better to add the version number in the derivation or to do it this way.
