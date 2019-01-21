From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 16:20:44 +0000
Message-ID: <54425.rc249510948@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249491442@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249491442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249510948
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/todo.nix b/pkgs/applications/version-management/sr-ht/todo.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchgit
> +, srht, python3Packages }:
> +
> +with python3Packages;
> +
> +buildPythonPackage rec {

> I'm also guessing now I should move core-sr-ht into pkgs/development/python-modules?

If it's not going to be used by any other package, you might as well keep it here. But definitely remove it from `all-packages.nix`.
