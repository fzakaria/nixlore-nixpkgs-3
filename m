From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-codereview: init at 2020-01-15
Date: Sun, 08 Mar 2020 09:12:32 +0000
Message-ID: <81966.rc389350401@nixpkgs.nixlore.dev>
In-Reply-To: <81966.patch.609650a3e8aa@nixpkgs.nixlore.dev>
References: <81966@nixpkgs.nixlore.dev> <81966.patch.609650a3e8aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81966#discussion_r389350401
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-codereview/default.nix b/pkgs/applications/version-management/git-and-tools/git-codereview/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage {

`buildGoPackage` without `deps.nix`? Plus, they seem to use go modules, see https://github.com/golang/review/blob/master/go.mod
