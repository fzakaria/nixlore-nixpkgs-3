From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cquery: init at 2018-03-25
Date: Tue, 27 Mar 2018 05:16:47 +0000
Message-ID: <37890.rc177310269@nixpkgs.nixlore.dev>
In-Reply-To: <37890.rc177246099@nixpkgs.nixlore.dev>
References: <37890@nixpkgs.nixlore.dev> <37890.rc177246099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37890#discussion_r177310269
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cquery/default.nix b/pkgs/development/tools/misc/cquery/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, fetchFromGitHub, makeWrapper
> +, cmake, llvmPackages, ncurses }:
> +
> +let
> +  src = fetchFromGitHub {
> +    owner = "cquery-project";
> +    repo = "cquery";
> +    rev = "e45a9ebbb6d8bfaf8bf1a3135b6faa910afea37e";

The latest release version has a few bugs that have since been fixed. This revision works better (at least in the code bases I tested it with).
