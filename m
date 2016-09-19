From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs cleanup
Date: Mon, 19 Sep 2016 01:27:13 +0000
Message-ID: <18730.rc79320652@nixpkgs.nixlore.dev>
In-Reply-To: <18730.rc79307252@nixpkgs.nixlore.dev>
References: <18730@nixpkgs.nixlore.dev> <18730.rc79307252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18730#discussion_r79320652
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -67,11 +61,17 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && withX)
> -    "-I${cairo.dev}/include/cairo";
> -
> -  preBuild = ''
> +  preConfigure = lib.optionalString srcRepo ''
> +    ./autogen.sh
> +  '' + lib.optionalString srcLocal ''

I just realized that all the tarballs already contain byte-compiled elisp files. Therefore that step was really detrimental to compilation time for the general case.
