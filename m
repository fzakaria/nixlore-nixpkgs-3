From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwlib: fix build using older odfpy
Date: Thu, 14 Sep 2017 09:39:04 +0000
Message-ID: <29361.rc138844175@nixpkgs.nixlore.dev>
In-Reply-To: <29361.patch.8cb696fa90a4@nixpkgs.nixlore.dev>
References: <29361@nixpkgs.nixlore.dev> <29361.patch.8cb696fa90a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29361#discussion_r138844175
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwlib/default.nix b/pkgs/development/python-modules/mwlib/default.nix
> @@ -0,0 +1,80 @@
> +{ stdenv, buildPythonPackage, fetchurl, fetchPypi, isPy3k, apipkg, bottle, gevent
> +, lxml, pillow, py, pyPdf, qserve, roman, simplejson, sqlite3dbm, timelib, pytest }:
> +
> +let
> +  pyparsing = buildPythonPackage rec {

We can't have multiple versions sneak into a closure.
