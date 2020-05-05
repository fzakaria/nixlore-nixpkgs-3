From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopass: Add passAlias parameter to derivation
Date: Tue, 05 May 2020 18:39:12 +0000
Message-ID: <85521.rc420325683@nixpkgs.nixlore.dev>
In-Reply-To: <85521.rc420323721@nixpkgs.nixlore.dev>
References: <85521@nixpkgs.nixlore.dev> <85521.rc420323721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85521#discussion_r420325683
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
> @@ -1,4 +1,11 @@
> -{ stdenv, buildGoModule, fetchFromGitHub, git, gnupg, xclip, wl-clipboard, installShellFiles, makeWrapper }:
> +{ stdenv, makeWrapper
> +, buildGoPackage, fetchFromGitHub, installShellFiles

Oops, yes, that seems like a rebase artifact - the package was using `buildGoPackage` before
