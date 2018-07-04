From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: fix build
Date: Wed, 04 Jul 2018 23:02:14 +0000
Message-ID: <43047.rc200208533@nixpkgs.nixlore.dev>
In-Reply-To: <43047.rc200208103@nixpkgs.nixlore.dev>
References: <43047@nixpkgs.nixlore.dev> <43047.rc200208103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43047#discussion_r200208533
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
> @@ -1,5 +1,6 @@
> -{ mkDerivation, lib, fetchFromGitHub, cmake, antlr
> -, qtbase, qttools, qscintilla, sqlite }:
> +{ mkDerivation, lib, fetchFromGitHub, qmake, antlr, qscintilla
> +, qtbase, qttools, sqlite

nope. in fact `sqlitebrowser` provides its own `qscintila` for the build process (but not even the old CMake derivation used this.
But you're absolutely right, I'll revert this to make the diff easier to read.
