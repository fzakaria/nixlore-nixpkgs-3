From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cupy: Move cudatoolkit to propagatedNativeBuildInputs to fix Thrust
Date: Wed, 15 Jan 2020 00:12:07 +0000
Message-ID: <77708.rc366638630@nixpkgs.nixlore.dev>
In-Reply-To: <77708.patch.2c8b9b33b885@nixpkgs.nixlore.dev>
References: <77708@nixpkgs.nixlore.dev> <77708.patch.2c8b9b33b885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77708#discussion_r366638630
X-GitHub-Login: jonringer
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

if it's just for nvcc to be on the path, this makes sense. Is there more that cudatoolkit provides?

My main concern is for cross compilation, in which it will get a binary of the wrong architecture.

However, seeing as  `linuxPackages.nvidia_x11` gets propagated as well, this expression probably isn't very cross compilation friendly
