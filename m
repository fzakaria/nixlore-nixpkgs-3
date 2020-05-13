From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: add avxSupport option
Date: Wed, 13 May 2020 21:37:42 +0000
Message-ID: <87546.rc424745842@nixpkgs.nixlore.dev>
In-Reply-To: <87546.rc424345356@nixpkgs.nixlore.dev>
References: <87546@nixpkgs.nixlore.dev> <87546.rc424345356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87546#discussion_r424745842
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/j/default.nix b/pkgs/development/interpreters/j/default.nix
> @@ -1,4 +1,6 @@
> -{ stdenv, fetchFromGitHub, readline, libedit, bc }:
> +{ stdenv, fetchFromGitHub, readline, libedit, bc
> +, avxSupport ? true

Ah, I should've clarified that. The package compiles fine without AVX support, but the testsuite fails since the resulting binary doesn't run on machines without AVX support. Running into that when trying to build the package was what prompted this PR in the first place.

To be clear though, the package in its current state in master already does require AVX support, so defaulting to true is the "no change to status quo, just make it configurable" option.
