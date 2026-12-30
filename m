From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDicts.ca-es: init at 6.3.0.4
Date: Wed, 30 Dec 2026 02:24:03 +0000
Message-ID: <609165.rc5093541728@nixpkgs.nixlore.dev>
In-Reply-To: <609165.patch.c73137a0fa13@nixpkgs.nixlore.dev>
References: <609165@nixpkgs.nixlore.dev> <609165.patch.c73137a0fa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609165#discussion_r5093541728
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230022403.N-ir8KtUMgSqfek_0l1njNNInKlNjnv0FJdXBNCohns@z>

> diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
> @@ -592,6 +592,22 @@ let
> [...]
> +      srcFileName = "ca";
> +      sourceRoot = "ca/dictionaries";
> +      readmeFile = "ca/README_ca.txt";
> +      shortDescription = "Catalan (Spain)";
> +      license = with lib.licenses; [
> +        gpl2Plus
> +        lgpl21Plus
> +      ];

```suggestion
      license =
        with lib.licenses;
        OR [
          gpl2Plus
          lgpl21Plus
        ];
```
The included doc file states:
> Llicència (a la vostra elecció):
                LGPL v. 2.1 o superior --  http://www.gnu.org/licenses/lgpl-2.1.html
                GPL v. 2.0 superior --  http://www.gnu.org/licenses/gpl-2.0.html

As per the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license-multiple):
> If the package is covered under multiple licenses, use license operators to produce compound licenses. These operators model the structure of SPDX license expressions, and their semantics are defined in the [SPDX specification](https://spdx.github.io/spdx-spec/v3.0.1/annexes/spdx-license-expressions/).

> If the user is able to choose between two or more licenses, use OR.
