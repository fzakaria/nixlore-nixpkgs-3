From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs cleanup
Date: Sun, 18 Sep 2016 14:39:21 +0000
Message-ID: <18730.rc79307252@nixpkgs.nixlore.dev>
In-Reply-To: <18730.patch.9f5c5b4be837@nixpkgs.nixlore.dev>
References: <18730@nixpkgs.nixlore.dev> <18730.patch.9f5c5b4be837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18730#discussion_r79307252
X-GitHub-Login: the-kenny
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

Is it really necessary to control this via that argument to the expression? We could just run it all the time and simplify the expression by removing `srcLocal`
