From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: init at 3.5
Date: Fri, 30 Aug 2019 12:18:24 +0000
Message-ID: <67759.rc319485616@nixpkgs.nixlore.dev>
In-Reply-To: <67759.patch.f33a122a18f9@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev> <67759.patch.f33a122a18f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759#discussion_r319485616
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, boost, ceres-solver, eigen,
> +  freeimage, glog, libGLU, glew, qt5,
> +  cudaSupport ? false, cudatoolkit ? null }:
> +
> +assert !cudaSupport || cudatoolkit != null;
> +
> +let boost_static = boost.override {enableStatic = true; };

Can you have consistent spacing here?

```suggestion
let boost_static = boost.override { enableStatic = true; };
```
