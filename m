From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sat, 28 Dec 2019 18:36:23 +0000
Message-ID: <75798.rc361808053@nixpkgs.nixlore.dev>
In-Reply-To: <75798.rc361807698@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.rc361807698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361808053
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/snappy/default.nix b/pkgs/development/libraries/snappy/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, cmake }:
> +{ stdenv, fetchFromGitHub, cmake, static ? false }:

See below. `enableShared` would suggest that shared and static libs would both appear in the output, but that is not possible.
