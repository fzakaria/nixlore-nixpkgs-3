From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: 3.10.0 -> 3.10.1 and make it work with Qt 5.9
Date: Thu, 02 Nov 2017 23:54:21 +0000
Message-ID: <31120.rc148688393@nixpkgs.nixlore.dev>
In-Reply-To: <31120.patch.dd18e063ef68@nixpkgs.nixlore.dev>
References: <31120@nixpkgs.nixlore.dev> <31120.patch.dd18e063ef68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31120#discussion_r148688393
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
> @@ -1,32 +1,42 @@
> -{ mkDerivation, lib, fetchFromGitHub, qtbase, qttools, sqlite, cmake }:
> +{ mkDerivation, lib, fetchFromGitHub, cmake, antlr
> +, qtbase, qttools, qscintilla, sqlite }:
>  
> -mkDerivation rec {
> -  version = "3.10.0";
> +let
> +  qscintillaLib = (qscintilla.override { withQt5 = true; });

`libsForQt5` provide `qscintilla` with `withQt5`, no need to override.
