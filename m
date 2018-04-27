From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: propagate `curl` and `unzip` dependencies
Date: Fri, 27 Apr 2018 18:37:38 +0000
Message-ID: <39619.rc184773338@nixpkgs.nixlore.dev>
In-Reply-To: <39619.patch.06c7d4d40dc7@nixpkgs.nixlore.dev>
References: <39619@nixpkgs.nixlore.dev> <39619.patch.06c7d4d40dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39619#discussion_r184773338
X-GitHub-Login: Mic92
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

`propagatedBuildInputs` are only meant for build dependencies and they work by accident in `nix-shell` too.  Use `--suffix PATH : ${curl}/bin` for `makeWrapper` below instead.
