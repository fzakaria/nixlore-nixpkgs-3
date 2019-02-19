From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Tue, 19 Feb 2019 23:06:07 +0000
Message-ID: <55422.rc258269550@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc257514030@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc257514030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r258269550
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCLI11_TESTING=OFF"

`doCheck = false` due to not able to have the code find gtest, despite trying several things (comments in code)
```
CMake Error at tests/CMakeLists.txt:2 (message):
  You have requested tests be built, but googletest is not downloaded.
  Please run:

      git submodule update --init
```
i also tried `fetchModules = true` but no luck

these are some things i tried with no effect:
```
  #  "-DNO_GTEST=ON"
  #  "-DGTEST_ROOT=${gtest.src}/googletest"
  #  "-DGTEST_INCLUDE_DIR=${gtest.dev}/include"
  #  "-DGTEST_HOME=${gtest}"
  #  "-DCMAKE_CURRENT_BINARY_DIR=${gtest.dev}/bin"
  #  "-DBUILD_SHARED_LIBS=ON"
  #  "-DGTEST_LIB_DIR=${gtest.dev}/lib"
```
