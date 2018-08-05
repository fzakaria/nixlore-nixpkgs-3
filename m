From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 12:53:01 +0000
Message-ID: <44446.rc207735497@nixpkgs.nixlore.dev>
In-Reply-To: <44446.patch.beeb973b93b2@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.patch.beeb973b93b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207735497
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -1,17 +1,18 @@
> -{ stdenv, fetchurl, buildPythonPackage, isPy3k }:
> +{ stdenv, fetchPypi, buildPythonPackage }:
> +
> +with stdenv.lib;

Why did you move that here?
