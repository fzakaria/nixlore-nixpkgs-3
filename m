From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.topkg: refactoring
Date: Fri, 15 Dec 2017 06:42:46 +0000
Message-ID: <32680.rc157132692@nixpkgs.nixlore.dev>
In-Reply-To: <32680.rc157093005@nixpkgs.nixlore.dev>
References: <32680@nixpkgs.nixlore.dev> <32680.rc157093005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32680#discussion_r157132692
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/topkg/default.nix b/pkgs/development/ocaml-modules/topkg/default.nix
> @@ -13,14 +17,15 @@ stdenv.mkDerivation rec {
>      sha256 = "1slrzbmyp81xhgsfwwqs2d6gxzvqx0gcp34rq00h5iblhcq7myx6";
>    };
>  
> -  nativeBuildInputs = [ opam ];

I’m not sure to understand your comment. I removed this line because no `opam` stuff from the environment (`$PATH`) is used during the build. Instead, the absolute path to `opam-installer` is resolved by `nix` when evaluating the `installPhase` attribute.

I’ve no clue how cross-compilation works with `nixpkgs` but I guess it’s not just a matter of having `opam` for the build architecture: how to get an OCaml cross-compiler? how to run it alongside `ocaml` for the build architecture (to run the build system, itself written in OCaml)?
