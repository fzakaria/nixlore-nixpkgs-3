From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 15:29:22 +0000
Message-ID: <39464.rc184432309@nixpkgs.nixlore.dev>
In-Reply-To: <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184432309
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -186,6 +206,13 @@ rec {
>  
>          } // lib.optionalAttrs (hardeningDisable != [] || hardeningEnable != []) {
>            NIX_HARDENING_ENABLE = enabledHardeningOptions;
> +        } // lib.optionalAttrs (outputs' != [ "out" ]) {
> +          outputs = outputs';
> +        } // lib.optionalAttrs doCheck' {
> +          doCheck = true;

I rather always set this one way or the other. Makes `set -u` in bash less annoying in principle.
