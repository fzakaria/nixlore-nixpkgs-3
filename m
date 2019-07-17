From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-crypt: include man pages in output
Date: Wed, 17 Jul 2019 01:09:56 +0000
Message-ID: <64936.rc304184651@nixpkgs.nixlore.dev>
In-Reply-To: <64936.patch.1e9373cb594c@nixpkgs.nixlore.dev>
References: <64936@nixpkgs.nixlore.dev> <64936.patch.1e9373cb594c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64936#discussion_r304184651
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix b/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix
> @@ -1,4 +1,6 @@
> -{ fetchFromGitHub, git, gnupg, makeWrapper, openssl, stdenv }:
> +{ fetchFromGitHub, git, gnupg, makeWrapper, openssl, stdenv
> +, libxslt, docbook_xsl
> +}:
>  
>  stdenv.mkDerivation rec {
>    name = "git-crypt-${version}";

while at it, you could use pname here.
