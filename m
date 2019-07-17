From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2midi: 0.3.7 -> 0.3.9.1
Date: Wed, 17 Jul 2019 18:26:37 +0000
Message-ID: <64993.rc304579087@nixpkgs.nixlore.dev>
In-Reply-To: <64993@nixpkgs.nixlore.dev>
References: <64993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64993#discussion_r304579087
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/video2midi/default.nix b/pkgs/development/python-modules/video2midi/default.nix
> @@ -1,24 +1,24 @@
> -{ stdenv, fetchFromGitHub, python2Packages, opencv3 }:
> +{ stdenv, fetchFromGitHub, pythonPackages, opencv3 }:
>  
>  let
> -  opencv3_ = python2Packages.toPythonModule (opencv3.override {
> +  opencv3_ = pythonPackages.toPythonModule (opencv3.override {

pythonPackages, python2Packages, and python27Packages are all aliases of each other.
