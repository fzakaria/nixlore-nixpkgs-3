From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: include numpy in python environment
Date: Tue, 27 Mar 2018 21:10:31 +0000
Message-ID: <37595.rc177573680@nixpkgs.nixlore.dev>
In-Reply-To: <37595.rc177572873@nixpkgs.nixlore.dev>
References: <37595@nixpkgs.nixlore.dev> <37595.rc177572873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37595#discussion_r177573680
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
> @@ -1,6 +1,6 @@
>  {
> -stdenv, fetchFromGitHub, cmake
> -,qtbase, qttools, python, libGLU_combined
> +stdenv, fetchFromGitHub, cmake, makeWrapper
> +,qtbase, qttools, python, pythonPackages, libGLU_combined

Actually, you should probably keep `python` and drop `pythonPackages`. You can use `python.pkgs` instead.
