From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deepin: use qt5.mkDerivation where needed, cleanup wrappers
Date: Mon, 22 Jul 2019 18:27:32 +0000
Message-ID: <65248.rc305969918@nixpkgs.nixlore.dev>
In-Reply-To: <65248.rc305848512@nixpkgs.nixlore.dev>
References: <65248@nixpkgs.nixlore.dev> <65248.rc305848512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65248#discussion_r305969918
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-calendar/default.nix b/pkgs/desktops/deepin/dde-calendar/default.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, fetchFromGitHub, pkgconfig, cmake, qttools,
> +{ stdenv, mkDerivation, fetchFromGitHub, pkgconfig, cmake, qttools,

These names do not exist outside of the scope of Qt packages, so I judge there is little risk of collision. There is a precedent for `mkDerivation` in particular; `haskellPackages` does the same thing.
