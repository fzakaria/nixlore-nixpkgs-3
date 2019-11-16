From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.47 -> 2.60
Date: Sat, 16 Nov 2019 10:43:54 +0000
Message-ID: <73474.rc347086467@nixpkgs.nixlore.dev>
In-Reply-To: <73474.patch.098a903ce214@nixpkgs.nixlore.dev>
References: <73474@nixpkgs.nixlore.dev> <73474.patch.098a903ce214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73474#discussion_r347086467
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/asymptote/default.nix b/pkgs/tools/graphics/asymptote/default.nix
> @@ -1,74 +1,72 @@
> [...]
> +    boehmgc ncurses readline gsl libsigsegv
> +    zlib perl
> +    texLive
> +    texinfo
> +    autoconf
> +    bison
> +    flex
> +    yacc

try adding `autoreconfHook` to `nativeBuildInputs` instead. All non-runtime dependencies should go there.
Is tex required at runtime or does it only build the docs? Then move it to `nativeBuildInputs`, too.
