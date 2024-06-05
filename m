From: "InfiniteCoder01" <InfiniteCoder01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake builds can't find `pthread.h`
Date: Wed, 05 Jun 2024 10:27:25 +0000
Message-ID: <74303.c2149446678@nixpkgs.nixlore.dev>
In-Reply-To: <74303@nixpkgs.nixlore.dev>
References: <74303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74303#issuecomment-2149446678
X-GitHub-Login: InfiniteCoder01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered this while making a flake for [VoxelEngine-Cpp](https://github.com/MihailRis/VoxelEngine-Cpp)
Error message:
```
➜  Latest (Git) git:(main) ✗ ./run.sh
mkdir: cannot create directory ‘build’: File exists
CMake Error at /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find Threads (missing: Threads_FOUND)
Call Stack (most recent call first):
  /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/FindThreads.cmake:226 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/CMakeFindDependencyMacro.cmake:76 (find_package)
  /nix/store/0airi7ppyn8qrf9xp1m1wx03qq6ragkg-glfw-3.4/lib/cmake/glfw3/glfw3Config.cmake:2 (find_dependency)
  CMakeLists.txt:136 (find_package)


-- Configuring incomplete, errors occurred!
make: *** No targets specified and no makefile found.  Stop.
./run.sh: line 6: build/VoxelEngine: No such file or directory
```

My current flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system: {
        devShells.default = with nixpkgs.legacyPackages.${system}; mkShell {
          nativeBuildInputs = [ cmake pkg-config ];
          buildInputs = [ libglvnd glfw glew zlib xorg.libpthreadstubs libpng libvorbis openal luajit  ];
          #                                              ^ Doesn't work
        };
    });
}
```
