From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: add an option to install the C source
Date: Tue, 27 Sep 2016 11:44:38 +0000
Message-ID: <18985.rc80673333@nixpkgs.nixlore.dev>
In-Reply-To: <18985.rc80639693@nixpkgs.nixlore.dev>
References: <18985@nixpkgs.nixlore.dev> <18985.rc80639693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18985#discussion_r80673333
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

I was told about inline patches in some other PR - that they should be downloadable from external source. And now I think that this is indeed good policy - it pushes you to improving upstream build process and making it more universal =)
