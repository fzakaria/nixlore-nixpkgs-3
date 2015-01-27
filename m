From: "dcapwell" <dcapwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [groovy 2.3.9] cannot build, bad sha256 hash
Date: Tue, 27 Jan 2015 00:14:45 +0000
Message-ID: <5997.c71566296@nixpkgs.nixlore.dev>
In-Reply-To: <5997@nixpkgs.nixlore.dev>
References: <5997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5997#issuecomment-71566296
X-GitHub-Login: dcapwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried using the last version in 14.12 channel but doesn't seem that this worked still.

```
$ nix-channel --add http://nixos.org/releases/nixos/14.12/nixos-14.12.335.676e8d7/ nixpkgs-14.12
$ nix-channel --update
$ nix-end -i groovy-2.3.8
...
loading initial cache file /private/var/folders/qh/f4d7nfz93tg5fcj3t261f9f40000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/Bootstrap.cmk/InitialCacheFlags.cmake
-- The C compiler identification is Clang 5.1.0
-- The CXX compiler identification is Clang 5.1.0
CMake Error at Modules/Platform/Darwin.cmake:211 (message):
  CMAKE_OSX_DEPLOYMENT_TARGET is '10.9' but CMAKE_OSX_SYSROOT:

   ""

  is not set to a MacOSX SDK with a recognized version.  Either set
  CMAKE_OSX_SYSROOT to a valid SDK or set CMAKE_OSX_DEPLOYMENT_TARGET to
  empty.
Call Stack (most recent call first):
  Modules/CMakeSystemSpecificInformation.cmake:36 (include)
  CMakeLists.txt:14 (project)


-- Configuring incomplete, errors occurred!
See also "/private/var/folders/qh/f4d7nfz93tg5fcj3t261f9f40000gp/T/nix-build-cmake-2.8.12.2.drv-0/cmake-2.8.12.2/CMakeFiles/CMakeOutput.log".
---------------------------------------------
Error when bootstrapping CMake:
Problem while running initial CMake
---------------------------------------------
builder for ‘/nix/store/9sx0m12dkcag96m4k73hjxr75qaga0sh-cmake-2.8.12.2.drv’ failed with exit code 11
cannot build derivation ‘/nix/store/1gmm2vz72whi2flf2v0768bc4h1kd5l4-clang-3.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mx49q5jc05aacs6nq49bsid9r24spw6i-libc++-3.4.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sbwr8h48a29qimgji5wmrgfb9w9r7jwn-clang-wrapper-3.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/31phkaiccqkdhljwhhldc13wqqphcr1h-stdenv.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/41nkvcix5cvk5gkwv40hjwk9w535sjqm-groovy-2.3.8.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/41nkvcix5cvk5gkwv40hjwk9w535sjqm-groovy-2.3.8.drv’ failed
```
