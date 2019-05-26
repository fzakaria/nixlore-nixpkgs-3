From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Po4a: 0.47 -> 0.55
Date: Sun, 26 May 2019 10:08:09 +0000
Message-ID: <62060.rc287590826@nixpkgs.nixlore.dev>
In-Reply-To: <62060.patch.2e900c9c4dba@nixpkgs.nixlore.dev>
References: <62060@nixpkgs.nixlore.dev> <62060.patch.2e900c9c4dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62060#discussion_r287590826
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12638,32 +12638,36 @@ let
> [...]
>        export SGML_CATALOG_FILES=${pkgs.docbook_sgml_dtd_41}/sgml/dtd/docbook-4.1/docbook.cat
>        ./Build test
>      '';
> +    installPhase = ''
> +      ./Build install
> +      for f in $out/bin/*; do
> +        substituteInPlace $f --replace "#! /usr/bin/env perl" "#!${perl}/bin/perl"
> +      done

Ah thanks for the context @volth 
Indeed I was surprised it wasn't changed automatically during fixup phase and re-adding `perl` to build inputs from within `perlPackages` felt clumsy to me so I went for the explicit patching.
In a future update maybe we'll be able to remove it, depending on where #61631 leads to.
