From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Wed, 26 Dec 2018 23:21:10 +0000
Message-ID: <51721.rc244060273@nixpkgs.nixlore.dev>
In-Reply-To: <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r244060273
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,80 @@
> [...]
> +    description = "Dynamically loaded extension libraries for GNU AWK";
> +    longDescription = ''
> +        The gawkextlib project provides several extension libraries for
> +        gawk (GNU AWK), as well as libgawkextlib containing some APIs that
> +        are useful for building gawk extension libraries. These libraries
> +        enable gawk to process XML data, interact with a PostgreSQL
> +        database, use the GD graphics library, and perform unlimited
> +        precision MPFR calculations.

Why not build those extensions separately? This provides around 10 different functions, they are not likely to be needed all at once.
