From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Thu, 16 Jan 2020 00:34:05 +0000
Message-ID: <76349.rc367178215@nixpkgs.nixlore.dev>
In-Reply-To: <76349@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r367178215
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, ghc, llvmPackages, packages, symlinkJoin, makeWrapper
> +{ lib, stdenv, ghc, llvmPackages, packages, buildEnv, makeWrapper

This one was reverted. I think this might just be a github diff bug, but we should verify this change isn’t getting into master accidentally.

https://github.com/NixOS/nixpkgs/pull/77523 corrects it in the 19.03/19.09/master merge-base.
