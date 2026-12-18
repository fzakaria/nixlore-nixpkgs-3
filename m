From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: build grammars into static archives under pkgsStatic
Date: Fri, 18 Dec 2026 18:38:05 +0000
Message-ID: <604332.rc4981737694@nixpkgs.nixlore.dev>
In-Reply-To: <604332.patch.3eb904dc5c97@nixpkgs.nixlore.dev>
References: <604332@nixpkgs.nixlore.dev> <604332.patch.3eb904dc5c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604332#discussion_r4981737694
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218183805.SF9xwTJHz1wXciF4amNv11Ltur5VxihpXyITt56YmFk@z>

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
> @@ -156,6 +178,10 @@ stdenv.mkDerivation (
>          cp -r queries $out
>        fi
>        runHook postInstall
> +    ''
> +    + lib.optionalString isStatic ''
> +      mkdir -p $out/lib
> +      mv $out/*.a $out/lib
>      '';

This is slightly off (running static part of the install after the `postInstall `hook), but it keeps the change no-rebuild and will be moot after https://github.com/NixOS/nixpkgs/pull/576327#issuecomment-7460623981 anyway.
