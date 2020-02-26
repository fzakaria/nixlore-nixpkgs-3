From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 14:56:24 +0000
Message-ID: <81033.rc384545003@nixpkgs.nixlore.dev>
In-Reply-To: <81033@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#discussion_r384545003
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-1/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-1/default.nix
> @@ -0,0 +1,551 @@
> +{ stdenv, callPackage, lib, fetchurl, fetchFromGitHub
> +, runCommand, runCommandCC, makeWrapper, recurseIntoAttrs
> +# this package (through the fixpoint glass)
> +, bazel

This is likely the wrong bazel. Not sure why we need that in here but you could change that to `bazel_1` in this file.
