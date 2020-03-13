From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hepmc3: 3.1.2 -> 3.2.0, add python support
Date: Fri, 13 Mar 2020 16:35:21 +0000
Message-ID: <82170.rc392340293@nixpkgs.nixlore.dev>
In-Reply-To: <82170.rc392027535@nixpkgs.nixlore.dev>
References: <82170@nixpkgs.nixlore.dev> <82170.rc392027535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82170#discussion_r392340293
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/hepmc3/default.nix b/pkgs/development/libraries/physics/hepmc3/default.nix
> @@ -1,28 +1,41 @@
> -{ stdenv, fetchurl, cmake, coreutils, root }:
> +{ stdenv, fetchurl, cmake, coreutils, python, root }:
> +
> +let
> +  pythonVersion = with stdenv.lib.versions; "${major python.version}${minor python.version}";

There is an important difference:
```
nix-repl> with (import ./. {}); with stdenv.lib.versions; "${major python.version}${minor python.version}"
"27"

nix-repl> with (import ./. {}); stdenv.lib.versions.majorMinor python.version                             
"2.7"
```
Applying your suggestion breaks the build.
