From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klavaro: 3.08 -> 3.09, patch format-string, espeak support
Date: Sat, 13 Jul 2019 16:28:02 +0000
Message-ID: <64488.rc303210895@nixpkgs.nixlore.dev>
In-Reply-To: <64488.patch.a4d8cd5d1914@nixpkgs.nixlore.dev>
References: <64488@nixpkgs.nixlore.dev> <64488.patch.a4d8cd5d1914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64488#discussion_r303210895
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/klavaro/default.nix b/pkgs/games/klavaro/default.nix
> @@ -1,17 +1,38 @@
> [...]
> -    sha256 = "0qmvr6d8wshwp0xvk5wbig4vlzxzcxrakhyhd32v8v3s18nhqsrc";
> +    sha256 = "12gml7h45b1w9s318h0d5wxw92h7pgajn2kh57j0ak9saq0yb0wr";
>    };
>  
>    nativeBuildInputs = [ intltool makeWrapper pkgconfig ];
>    buildInputs = [ curl gtk3 ];
>  
> +  patches = [ (builtins.toFile "format-string" ''

don't you think this is a rather, interesting way to patch things?
Is this your patch @dtzWill?
