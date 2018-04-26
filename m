From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 17:17:46 +0000
Message-ID: <39464.rc184467292@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184432309@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184432309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184467292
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

Mmm let me say again how I think things are slowly in case I have it wrong.

Today:
- `foo = true;` -> in drv, `export foo=1`
- `foo = false` -> in drv, `# nothing`
- `# no attr` -> not in drv, `# nothing`

How I want:
- `foo = true;` -> in drv, `export foo=1`
- `foo = false` -> in drv, `export foo=`
- `# no attr` -> not in drv, `# nothing`

`foo=` is certainly a thing in bash, and based on http://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap08.html I think should be a thing in env vars too. The difference I care about is what happens with `$doCheck` and `set -u`. I'd like to get rid of the `${doCheck:-}` stuff we have today,

Both `$doCheck` `${doCheck:-}` *without* `set -u` work with today and what I want. I assume you meant I wanted `export doCheck=0` or something.
