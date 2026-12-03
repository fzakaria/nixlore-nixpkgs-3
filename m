From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jacket: init at 0.46.1
Date: Thu, 03 Dec 2026 20:24:40 +0000
Message-ID: <596871.rc4790963579@nixpkgs.nixlore.dev>
In-Reply-To: <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
References: <596871@nixpkgs.nixlore.dev> <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596871#discussion_r4790963579
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203202440.ZdlRWH5bR-kcgEQ8aUAjcZe0ziysC7fxgEkAOpJqeVo@z>

> diff --git a/pkgs/by-name/ja/jacket/package.nix b/pkgs/by-name/ja/jacket/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Unofficial Jai toolchain with a compiler, language server, formatter, linter and project manager";
> +    homepage = "https://github.com/matteopolak/jacket";
> +    changelog = "https://github.com/matteopolak/jacket/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.agpl3Plus;

The `stdlib` this ships is licenced as GPL OR MIT OR APACHE:

> The files in this directory are yours to use under any one of these, at your option:
> - the GNU Affero General Public License, version 3 or later, with the jaic Runtime Library Exception (LICENSE and LICENSE-EXCEPTION at the root of the Jacket repository);
> - the MIT License (LICENSE-MIT);
> - the Apache License, Version 2.0 (LICENSE-APACHE).

https://github.com/matteopolak/jacket/blob/main/stdlib/LICENSE.md


This should be reflected in here.

EDIT: probably something like:
```
`with lib.licenses; AND [ agpl3Plus mit asl20 ]`
```
