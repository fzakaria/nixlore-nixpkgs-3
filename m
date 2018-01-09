From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Tue, 09 Jan 2018 11:57:28 +0000
Message-ID: <32760.rc160387507@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.79c358b1bd10@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.79c358b1bd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r160387507
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
> @@ -0,0 +1,56 @@
> +{ buildPythonPackage, fetchPypi, fetchpatch, python, stdenv, pythonPackages }:
> +
> +let
> +  # pyparser only builds with parse == 1.6.5
> +  parse = buildPythonPackage rec {

We can't have "private" packages inside `python-packages.nix` as that could cause collisions.
