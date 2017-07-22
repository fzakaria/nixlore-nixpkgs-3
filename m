From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Sat, 22 Jul 2017 07:52:39 +0000
Message-ID: <27505.rc128892047@nixpkgs.nixlore.dev>
In-Reply-To: <27505.rc128891644@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev> <27505.rc128891644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#discussion_r128892047
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnss-sdr/default.nix b/pkgs/applications/misc/gnss-sdr/default.nix
> @@ -0,0 +1,61 @@
> +{ stdenv, fetchFromGitHub
> +, armadillo
> +, blas

Looking at their [CMakelists.txt](https://github.com/gnss-sdr/gnss-sdr/blob/master/CMakeLists.txt). It seems they do the following:
- Require [CMake finds LAPACK](https://github.com/gnss-sdr/gnss-sdr/blob/d77f48f55cfd3f1fa0fc6ae08686a5a16af4b725/CMakeLists.txt#L748)
- Require [CMake finds BLAS](https://github.com/gnss-sdr/gnss-sdr/blob/d77f48f55cfd3f1fa0fc6ae08686a5a16af4b725/CMakeLists.txt#L771)
- Try to find armadillo
  - If it is not found, build it with the previously [found LAPACK and BLAS](https://github.com/gnss-sdr/gnss-sdr/blob/d77f48f55cfd3f1fa0fc6ae08686a5a16af4b725/CMakeLists.txt#L922)
  - If it is found, just use it and [ignore which LAPACK and BLAS](https://github.com/gnss-sdr/gnss-sdr/blob/d77f48f55cfd3f1fa0fc6ae08686a5a16af4b725/CMakeLists.txt#L932) was actually found previously.

So I think that by adding lapack and blas to the derivation, we actually just pass the first two stages and then drop the found lapack and blas. I think we could get this working by just forcing CMake to pass these first two stages via:
```
cmakeFlags = [ "-DBLAS=YES" "-DLAPACK=YES" ];
```
