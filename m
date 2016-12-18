From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Eliom 6 and various OCaml package updates
Date: Sun, 18 Dec 2016 19:02:58 +0000
Message-ID: <21261.rc92948232@nixpkgs.nixlore.dev>
In-Reply-To: <21261.rc92941923@nixpkgs.nixlore.dev>
References: <21261@nixpkgs.nixlore.dev> <21261.rc92941923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21261#discussion_r92948232
X-GitHub-Login: vbgl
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

There was no reason to use it in the first place, so I think. It is not documented, I don’t know what benefits it brings (my guess: none), it makes obscure derivations that are clear otherwise (by introducing an intermediate layer that is not needed).
