From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cupy: Move cudatoolkit to propagatedNativeBuildInputs to fix Thrust
Date: Mon, 30 Mar 2020 19:20:00 +0000
Message-ID: <77708.rc400435453@nixpkgs.nixlore.dev>
In-Reply-To: <77708.rc366638630@nixpkgs.nixlore.dev>
References: <77708@nixpkgs.nixlore.dev> <77708.rc366638630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77708#discussion_r400435453
X-GitHub-Login: veprbl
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

> `cudatoolkit` has both `nvcc` used at build time and libraries linked at runtime.

If `cudatoolkit` doesn't contain any python libraries then it should not be in `propagated`. Now for libraries to link it should be in `buildInputs`. I believe, there is some strange thing that may be specific to python derivations, where binaries may not be visible unless they are also in `nativeBuildInputs` [1]. I never dug into this, but it seems like a bug in nixpkgs, so you might need to also have it in `nativeBuildInputs` as a workaround.

[1] https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299278096
