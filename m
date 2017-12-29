From: "ledif" <ledif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastpbkdf2: init at version 1.0.0
Date: Fri, 29 Dec 2017 04:20:24 +0000
Message-ID: <33155.rc159023989@nixpkgs.nixlore.dev>
In-Reply-To: <33155.rc159022688@nixpkgs.nixlore.dev>
References: <33155@nixpkgs.nixlore.dev> <33155.rc159022688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33155#discussion_r159023989
X-GitHub-Login: ledif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fastpbkdf2/default.nix b/pkgs/development/libraries/fastpbkdf2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  preBuild = ''
> +    makeFlagsArray=(CFLAGS="-std=c99 -O3 -g")
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{lib,include/fastpbkdf2}
> +    cp *.a $out/lib

This package only has a static library, and I do not know of a way to make it generate a shared library without patching the Makefile.
