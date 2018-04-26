From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 15:43:17 +0000
Message-ID: <39464.rc184437422@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184432309@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184432309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184437422
X-GitHub-Login: oxij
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

But `setup.sh` inspects nullness of these variables, not their values ( =/ ). And I didn't change that part.
