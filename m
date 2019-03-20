From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] purescript: fix purescript derivation using easy-purescript-nix
Date: Wed, 20 Mar 2019 13:32:54 +0000
Message-ID: <57927.rc267338203@nixpkgs.nixlore.dev>
In-Reply-To: <57927.patch.5aaf79d189a5@nixpkgs.nixlore.dev>
References: <57927@nixpkgs.nixlore.dev> <57927.patch.5aaf79d189a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57927#discussion_r267338203
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -0,0 +1,53 @@
> +{ pkgs ? import <nixpkgs> {} }:

In nixpkgs, we never want to re-import nixpkgs. Instead, we want to receive the dependent packages as parameters. For example:

```suggestion
{ stdenv, fetchurl, zlib, gmp, ncurses5 }:
```

and then subsequent references drop the `pkgs.` prefix.
