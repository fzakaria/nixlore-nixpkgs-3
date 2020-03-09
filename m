From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-codereview: init at 2020-01-15
Date: Mon, 09 Mar 2020 01:07:27 +0000
Message-ID: <81966.rc389427090@nixpkgs.nixlore.dev>
In-Reply-To: <81966.rc389350401@nixpkgs.nixlore.dev>
References: <81966@nixpkgs.nixlore.dev> <81966.rc389350401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81966#discussion_r389427090
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-codereview/default.nix b/pkgs/applications/version-management/git-and-tools/git-codereview/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage {

Actually, `buildGoModule` is less preferable since it abuses fixed-output derivations https://github.com/NixOS/nix/issues/2270
