From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pagmo2, pythonPackages.pygmo refactor fix broken packages
Date: Tue, 11 Dec 2018 16:20:11 +0000
Message-ID: <51399.rc240681657@nixpkgs.nixlore.dev>
In-Reply-To: <51399.rc239324289@nixpkgs.nixlore.dev>
References: <51399@nixpkgs.nixlore.dev> <51399.rc239324289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51399#discussion_r240681657
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygmo/default.nix b/pkgs/development/python-modules/pygmo/default.nix
> @@ -15,21 +15,15 @@
> [...]
>  
>    buildInputs = [ cmake eigen nlopt ipopt boost pagmo2 ];
>    propagatedBuildInputs = [ numpy cloudpickle ipyparallel numba ];
>  
>    preBuild = ''
> -    cp -v -r $src/* .
> -    cmake -DCMAKE_INSTALL_PREFIX=$out -DPAGMO_BUILD_TESTS=no -DCMAKE_SYSTEM_NAME=Linux -DPagmo_DIR=${pagmo2} -DPAGMO_BUILD_PYGMO=yes -DPAGMO_BUILD_PAGMO=no -DPAGMO_WITH_EIGEN3=yes -DPAGMO_WITH_NLOPT=yes -DNLOPT_LIBRARY=${nlopt}/lib/libnlopt_cxx.so -DPAGMO_WITH_IPOPT=yes -DIPOPT=${ipopt}
> +    cmake -DCMAKE_INSTALL_PREFIX=$out -DPAGMO_BUILD_TESTS=no -DCMAKE_SYSTEM_NAME=Linux -DPagmo_DIR=${pagmo2} -DPAGMO_BUILD_PYGMO=yes -DPAGMO_BUILD_PAGMO=no -DPAGMO_WITH_EIGEN3=yes -DPAGMO_WITH_NLOPT=yes -DNLOPT_LIBRARY=${nlopt}/lib/libnlopt.so -DPAGMO_WITH_IPOPT=yes

And I think doing anything to use the compilation output of pagmo will fail because we have to compile with different versions of python.
