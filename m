From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sphinxsearch: Add support for MySQL & xmlpipe2
Date: Thu, 27 Feb 2020 16:25:50 +0000
Message-ID: <80727.rc385220039@nixpkgs.nixlore.dev>
In-Reply-To: <80727.rc385217077@nixpkgs.nixlore.dev>
References: <80727@nixpkgs.nixlore.dev> <80727.rc385217077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80727#discussion_r385220039
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
> @@ -31,6 +31,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  CXXFLAGS = stdenv.lib.optionals stdenv.isDarwin [
> +    # see upstream bug: http://sphinxsearch.com/bugs/view.php?id=2578
> +    # workaround for "error: invalid suffix on literal
> +    "-Wno-reserved-user-defined-literal"
> +    # workaround for "error: non-constant-expression cannot be narrowed from type 'long' to 'int'"
> +    "-Wno-c++11-narrowing"
> +  ];

whoops :)
