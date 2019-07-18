From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2midi: 0.3.7 -> 0.3.9.1
Date: Thu, 18 Jul 2019 17:35:35 +0000
Message-ID: <64993.rc305035655@nixpkgs.nixlore.dev>
In-Reply-To: <64993.rc304579087@nixpkgs.nixlore.dev>
References: <64993@nixpkgs.nixlore.dev> <64993.rc304579087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64993#discussion_r305035655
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

Try doing `python3Packages`, this will use python3.7 and related packages.

I'm all for ripping out python2, please do so :)
