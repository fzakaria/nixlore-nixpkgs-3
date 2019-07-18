From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2midi: 0.3.7 -> 0.3.9.1
Date: Thu, 18 Jul 2019 19:34:30 +0000
Message-ID: <64993.rc305081710@nixpkgs.nixlore.dev>
In-Reply-To: <64993@nixpkgs.nixlore.dev>
References: <64993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64993#discussion_r305081710
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/video2midi/default.nix b/pkgs/development/python-modules/video2midi/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -  opencv3_ = python2Packages.toPythonModule (opencv3.override {
> +  opencv3_ = pythonPackages.toPythonModule (opencv3.override {
>      enablePython = true;
> -    pythonPackages = python2Packages;
> +    pythonPackages = pythonPackages;
>      enableFfmpeg = true;
>    });
>  in stdenv.mkDerivation rec {

This shouldn't use `stdenv.mkDerivation` but `buildPythonApplication`.

see https://github.com/NixOS/nixpkgs/pull/64993#issuecomment-512955928.
