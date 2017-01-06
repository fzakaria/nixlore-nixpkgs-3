From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Eliom 6 and various OCaml package updates
Date: Fri, 06 Jan 2017 11:10:29 +0000
Message-ID: <21261.rc94931860@nixpkgs.nixlore.dev>
In-Reply-To: <21261.rc92941923@nixpkgs.nixlore.dev>
References: <21261@nixpkgs.nixlore.dev> <21261.rc92941923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21261#discussion_r94931860
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uutf/default.nix b/pkgs/development/ocaml-modules/uutf/default.nix
> @@ -1,37 +1,26 @@
> [...]
>  in
>  
> -buildOcaml rec {
> -  name = pname;
> -  version = "0.9.4";
> -
> -  minimumSupportedOcamlVersion = "4.00.0";
> +stdenv.mkDerivation rec {

I guess the idea of `  buildOcaml`   is to minimize code duplication by sharing common code, but it is very little in the case of ocaml, since seemingly every package has a different build process.
