From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.topkg: refactoring
Date: Fri, 15 Dec 2017 13:12:38 +0000
Message-ID: <32680.rc157197223@nixpkgs.nixlore.dev>
In-Reply-To: <32680.rc157093005@nixpkgs.nixlore.dev>
References: <32680@nixpkgs.nixlore.dev> <32680.rc157093005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32680#discussion_r157197223
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/topkg/default.nix b/pkgs/development/ocaml-modules/topkg/default.nix
> @@ -13,14 +17,15 @@ stdenv.mkDerivation rec {
>      sha256 = "1slrzbmyp81xhgsfwwqs2d6gxzvqx0gcp34rq00h5iblhcq7myx6";
>    };
>  
> -  nativeBuildInputs = [ opam ];

I know that cross compilation for OCaml is not implemented in Nixpkgs, so there is no practical reason to keep this line, but the way it works is that during native compilation `callPackage topkg/default.nix` will be called once, and the value of `nativeBuildInputs` will have no effect on the value of `opam`, but during cross compilation it will be called again, with the value of `nativeBuildInputs` from the first call affecting the value of `opam` in the second call.
