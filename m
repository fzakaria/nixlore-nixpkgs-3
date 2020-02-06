From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] subunit: 1.1.0 -> 1.3.0
Date: Thu, 06 Feb 2020 21:05:14 +0000
Message-ID: <78876.rc376081239@nixpkgs.nixlore.dev>
In-Reply-To: <78876.patch.5693611d5965@nixpkgs.nixlore.dev>
References: <78876@nixpkgs.nixlore.dev> <78876.patch.5693611d5965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78876#discussion_r376081239
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/subunit/default.nix b/pkgs/development/libraries/subunit/default.nix
> @@ -1,17 +1,19 @@
> -{ stdenv, fetchurl, pkgconfig, check, cppunit, perl, pythonPackages }:
> +{ stdenv, fetchFromGitHub, pkg-config, check, cppunit, perl, pythonPackages }:

needs autotools
```suggestion
{ stdenv, fetchFromGitHub, pkg-config, autoreconfHook, check, cppunit, perl, pythonPackages }:
```
