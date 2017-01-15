From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Dependencies for realms-wiki
Date: Sun, 15 Jan 2017 16:33:45 +0000
Message-ID: <21873.rc96141550@nixpkgs.nixlore.dev>
In-Reply-To: <21873.rc96140499@nixpkgs.nixlore.dev>
References: <21873@nixpkgs.nixlore.dev> <21873.rc96140499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21873#discussion_r96141550
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dulwich.nix b/pkgs/development/python-modules/dulwich.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, fetchurl
> +, pkgs, gevent, geventhttpclient, mock, fastimport }:

You can explicitly pass the package to `callPackage`, e.g. `inherit (pkgs) git;`,
