From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rewrite python onboarding tutorials in manual
Date: Mon, 11 May 2020 18:20:44 +0000
Message-ID: <87450.rc423231026@nixpkgs.nixlore.dev>
In-Reply-To: <87450.rc423203254@nixpkgs.nixlore.dev>
References: <87450@nixpkgs.nixlore.dev> <87450.rc423203254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87450#discussion_r423231026
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -36,139 +36,208 @@ The Nix and NixOS manuals explain how packages are generally installed. In the
> [...]
> -
> -##### Environment defined in separate `.nix` file
> -
> -Create a file, e.g. `build.nix`, with the following expression
> -```nix
> -with import <nixpkgs> {};
> +Applications on Nix are typically installed into your user profile imperatively
> +using `nix-env -i`, and on NixOS declaratively by adding the package name to

If a file does not contain an attribute set, but only a top-level derivation you need to use `nix-env -i -f ...`.
