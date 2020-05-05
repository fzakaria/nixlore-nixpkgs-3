From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopass: Add passAlias parameter to derivation
Date: Tue, 05 May 2020 18:35:45 +0000
Message-ID: <85521.rc420323721@nixpkgs.nixlore.dev>
In-Reply-To: <85521.patch.ae19e155a5bf@nixpkgs.nixlore.dev>
References: <85521@nixpkgs.nixlore.dev> <85521.patch.ae19e155a5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85521#discussion_r420323721
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
> @@ -1,4 +1,11 @@
> -{ stdenv, buildGoModule, fetchFromGitHub, git, gnupg, xclip, wl-clipboard, installShellFiles, makeWrapper }:
> +{ stdenv, makeWrapper
> +, buildGoPackage, fetchFromGitHub, installShellFiles

You changed this here to `buildGoPackage` but further down you are using `buildGoModule`
