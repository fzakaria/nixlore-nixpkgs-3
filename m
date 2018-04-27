From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: propagate `curl` and `unzip` dependencies
Date: Fri, 27 Apr 2018 18:45:11 +0000
Message-ID: <39619.rc184775278@nixpkgs.nixlore.dev>
In-Reply-To: <39619.rc184773338@nixpkgs.nixlore.dev>
References: <39619@nixpkgs.nixlore.dev> <39619.rc184773338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39619#discussion_r184775278
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
> @@ -47,7 +47,8 @@ in stdenv.mkDerivation rec {
>    name = "opam-${version}";
>    version = "1.2.2";
>  
> -  buildInputs = [ unzip curl ncurses ocaml makeWrapper];
> +  buildInputs = [ ncurses ocaml makeWrapper ];
> +  propagatedBuildInputs = [ unzip curl ];

Oh? I thought it was for things that had to also be in `PATH`. Re-readyng the nixpkgs manual it looks like I've missed quite a lot of cross-related changes. Anyway, fixed, thanks!
