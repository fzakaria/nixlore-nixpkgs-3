From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: Fix dependencies on Darwin
Date: Thu, 23 Aug 2018 08:50:43 +0000
Message-ID: <45495.rc212229939@nixpkgs.nixlore.dev>
In-Reply-To: <45495.patch.c9c3663d3eb2@nixpkgs.nixlore.dev>
References: <45495@nixpkgs.nixlore.dev> <45495.patch.c9c3663d3eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45495#discussion_r212229939
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv, lib, pkgs, fetchurl, buildEnv
>  , coreutils, gnused, getopt, git, tree, gnupg, which, procps, qrencode
>  , makeWrapper
> +, openssl ? stdenv.isDarwin

This doesn't make sense, it defines a boolean as default value for the `openssl` argument - which is a derivation, not a boolean.  Just `openssl` should be fine.
