From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 17:54:19 +0000
Message-ID: <39464.rc184478498@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184432309@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184432309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184478498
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

BTW I'd also consider doing
```rust
let doCheck0 = doCheck && stdenv.hostPlatform == stdenv.buildPlatform; in
let doCheck = doCheck0; in ...
```

so that shadowing prevents using the wrong version, and we can just do `inherit doInstall;` here.
