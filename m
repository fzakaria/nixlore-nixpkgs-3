From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastpbkdf2: init at version 1.0.0
Date: Fri, 29 Dec 2017 03:43:24 +0000
Message-ID: <33155.rc159022688@nixpkgs.nixlore.dev>
In-Reply-To: <33155.patch.2ec2408bef89@nixpkgs.nixlore.dev>
References: <33155@nixpkgs.nixlore.dev> <33155.patch.2ec2408bef89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33155#discussion_r159022688
X-GitHub-Login: lukateras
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

Do they only ship static libraries? If there is some way to tweak build system to emit dynamic libraries (I think in case of macOS it's dylibs), it would be better.
