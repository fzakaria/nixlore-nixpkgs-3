From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] js_of_ocaml: fix jbuild (explicitly call bash)
Date: Sun, 24 Sep 2017 20:12:47 +0000
Message-ID: <29749.rc140666436@nixpkgs.nixlore.dev>
In-Reply-To: <29749.patch.8d0367864a87@nixpkgs.nixlore.dev>
References: <29749@nixpkgs.nixlore.dev> <29749.patch.8d0367864a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29749#discussion_r140666436
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix b/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix
> @@ -11,5 +11,7 @@ stdenv.mkDerivation rec {
>  
>  	propagatedBuildInputs = [ js_of_ocaml-compiler uchar ];
>  
> +  patches = [ ./jbuild.diff ];

This is usually done with `patchShebangs` in the `postPatch` phase.
