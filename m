From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.alcotest:_0.8.5_=E2=86=92_1.0.1?=
Date: Tue, 14 Apr 2020 10:55:16 +0000
Message-ID: <85194.rc408047019@nixpkgs.nixlore.dev>
In-Reply-To: <85194.patch.84d292a5a6dc@nixpkgs.nixlore.dev>
References: <85194@nixpkgs.nixlore.dev> <85194.patch.84d292a5a6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85194#discussion_r408047019
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/base64/default.nix b/pkgs/development/ocaml-modules/base64/default.nix
> @@ -13,9 +13,16 @@ buildDunePackage {
> [...]
> +  # Fix test-suite for alcotest ≥ 1.0
> +  patches = [(fetchpatch {
> +    url = "https://github.com/mirage/ocaml-base64/commit/8d334d02aa52875158fae3e2fb8fe0a5596598d0.patch";
> +    sha256 = "0lvqdp98qavpzis1wgwh3ijajq79hq47898gsrk37fpyjbrdzf5q";
> +  })];
>  
>    doCheck = true;
> +  checkInputs = lib.optional doCheck alcotest;

Not sure, but doesn't `mkDerivation` already [remove `checkInputs`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L136) for you if `doCheck` is disabled?
