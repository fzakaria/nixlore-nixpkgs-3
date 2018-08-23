From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: Fix dependencies on Darwin
Date: Thu, 23 Aug 2018 09:02:07 +0000
Message-ID: <45495.rc212233274@nixpkgs.nixlore.dev>
In-Reply-To: <45495.rc212229939@nixpkgs.nixlore.dev>
References: <45495@nixpkgs.nixlore.dev> <45495.rc212229939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45495#discussion_r212233274
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv, lib, pkgs, fetchurl, buildEnv
>  , coreutils, gnused, getopt, git, tree, gnupg, which, procps, qrencode
>  , makeWrapper
> +, openssl ? stdenv.isDarwin

Ah, I see, thanks for the comment! I will fix this.
