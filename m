From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Mon, 06 Feb 2017 20:40:57 +0000
Message-ID: <22297.rc99678808@nixpkgs.nixlore.dev>
In-Reply-To: <22297.patch.487229654ed2@nixpkgs.nixlore.dev>
References: <22297@nixpkgs.nixlore.dev> <22297.patch.487229654ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297#discussion_r99678808
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/incremental/default.nix b/pkgs/development/python-modules/incremental/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, pkgs }:
> +
> +pkgs.python27Packages.buildPythonPackage rec {

Don't pass in `pkgs`, nor `pythonpackages`. Instead, have the packages as parameters.
