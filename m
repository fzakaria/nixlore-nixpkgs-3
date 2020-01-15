From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cupy: Move cudatoolkit to propagatedNativeBuildInputs to fix Thrust
Date: Wed, 15 Jan 2020 06:00:17 +0000
Message-ID: <77708.rc366706893@nixpkgs.nixlore.dev>
In-Reply-To: <77708.rc366638630@nixpkgs.nixlore.dev>
References: <77708@nixpkgs.nixlore.dev> <77708.rc366638630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77708#discussion_r366706893
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -18,8 +18,11 @@ buildPythonPackage rec {
>      mock
>    ];
>  
> -  propagatedBuildInputs = [
> +  propagatedNativeBuildInputs = [

`cudatoolkit` has both `nvcc` used at build time and libraries linked at runtime. I have no idea whether it might support cross compilation. But the question is entirely moot at this time, as we only package it for Linux x86-64.
