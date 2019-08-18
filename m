From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated fix for Perl programs on Darwin
Date: Sun, 18 Aug 2019 22:53:15 +0000
Message-ID: <66446.rc315006029@nixpkgs.nixlore.dev>
In-Reply-To: <66446.patch.96cdbdf94e67@nixpkgs.nixlore.dev>
References: <66446@nixpkgs.nixlore.dev> <66446.patch.96cdbdf94e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66446#discussion_r315006029
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/biber/default.nix b/pkgs/tools/typesetting/biber/default.nix
> @@ -20,7 +20,11 @@ perlPackages.buildPerlModule {
>      ClassAccessor TextCSV TextCSV_XS TextRoman DataUniqid LinguaTranslit SortKey
>      TestDifferences
>      PerlIOutf8_strict
> -  ];
> +  ] ++ stdenv.lib.optional stdenv.isDarwin shortenPerlShebang;
> +
> +  postInstall = stdenv.lib.optional stdenv.isDarwin ''

```suggestion
  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
```
