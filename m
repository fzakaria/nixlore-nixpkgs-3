From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Eliom 6 and various OCaml package updates
Date: Sun, 18 Dec 2016 13:53:59 +0000
Message-ID: <21261.rc92941923@nixpkgs.nixlore.dev>
In-Reply-To: <21261.patch.7ebe29a56c4b@nixpkgs.nixlore.dev>
References: <21261@nixpkgs.nixlore.dev> <21261.patch.7ebe29a56c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21261#discussion_r92941923
X-GitHub-Login: FlorentBecker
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

Any reason you're not using buildOcaml anymore?
