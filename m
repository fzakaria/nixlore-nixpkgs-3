From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: Use proper quoting for structuredAttrs with whitespace
Date: Mon, 21 Dec 2026 21:54:57 +0000
Message-ID: <605700.rc5008496325@nixpkgs.nixlore.dev>
In-Reply-To: <605700.patch.2cf954384b01@nixpkgs.nixlore.dev>
References: <605700@nixpkgs.nixlore.dev> <605700.patch.2cf954384b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605700#discussion_r5008496325
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -619,9 +619,9 @@ rec {
> [...]
>            fi
>            for i in "''${paths[@]}"; do
> -            ${optionalString (!failOnMissing) "if test -d $i; then "}${lndir}/bin/lndir -silent $i $out${
> -              optionalString (!failOnMissing) "; fi"
> -            }
> +            ${
> +              optionalString (!failOnMissing) ''if test -d "$i"; then ''
> +            }${lndir}/bin/lndir -silent "$i" $out${optionalString (!failOnMissing) "; fi"}

Why not

```suggestion
            }${lib.getExe lndir} -silent "$i" $out${optionalString (!failOnMissing) "; fi"}
```
