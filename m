From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: split the (mostly empty) runtime dependencies of static builds into a separate output
Date: Mon, 12 Apr 2021 00:26:46 +0000
Message-ID: <87879.rc611269102@nixpkgs.nixlore.dev>
In-Reply-To: <87879.patch.f4fc277ba3d6@nixpkgs.nixlore.dev>
References: <87879@nixpkgs.nixlore.dev> <87879.patch.f4fc277ba3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87879#discussion_r611269102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -48,9 +48,22 @@ let
> [...]
> +      substituteInPlace Configurations/unix-Makefile.tmpl \
> +        --replace 'ENGINESDIR=$(libdir)/engines-{- $sover_dirname -}' \
> +                  'ENGINESDIR=$(OPENSSLDIR)/engines-{- $sover_dirname -}'
>      '';
>  
> -    outputs = [ "bin" "dev" "out" "man" ] ++ optional withDocs "doc";
> +    outputs =
> +      [ "bin" "dev" "out" "man" ]

```suggestion
    outputs = [ "bin" "dev" "out" "man" ]
```
