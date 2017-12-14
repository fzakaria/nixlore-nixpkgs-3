From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.topkg: refactoring
Date: Thu, 14 Dec 2017 23:48:10 +0000
Message-ID: <32680.rc157093005@nixpkgs.nixlore.dev>
In-Reply-To: <32680.patch.6328c97a7b80@nixpkgs.nixlore.dev>
References: <32680@nixpkgs.nixlore.dev> <32680.patch.6328c97a7b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32680#discussion_r157093005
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

Conceptually this line should be left as is because it changes the `opam` used for cross compilation.
