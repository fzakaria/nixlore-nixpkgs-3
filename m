From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bs-platform: 7.0.1 -> 7.2.0
Date: Mon, 09 Mar 2020 09:14:10 +0000
Message-ID: <82068.rc389536473@nixpkgs.nixlore.dev>
In-Reply-To: <82068.patch.0f0cb0b85752@nixpkgs.nixlore.dev>
References: <82068@nixpkgs.nixlore.dev> <82068.patch.0f0cb0b85752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82068#discussion_r389536473
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
> @@ -41,10 +47,13 @@ stdenv.mkDerivation {
> [...]
> +    mkdir $out/lib/ocaml
> +    cp jscomp/runtime/js.* jscomp/runtime/*.cm* $out/lib/ocaml
> +    cp jscomp/others/*.ml jscomp/others/*.mli jscomp/others/*.cm* $out/lib/ocaml
> +    cp jscomp/stdlib-406/*.ml jscomp/stdlib-406/*.mli jscomp/stdlib-406/*.cm* $out/lib/ocaml
>      cp bsconfig.json package.json $out
> -    ln -s $out/lib/bsb $out/bin/bsb
> -    ln -s $out/lib/bsc $out/bin/bsc
> -    ln -s $out/lib/bsrefmt $out/bin/bsrefmt

bsrefmt is gone?
