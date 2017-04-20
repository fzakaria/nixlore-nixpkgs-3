From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binder and pybind11 packages
Date: Thu, 20 Apr 2017 20:31:55 +0000
Message-ID: <25065.c295898048@nixpkgs.nixlore.dev>
In-Reply-To: <25065@nixpkgs.nixlore.dev>
References: <25065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25065#issuecomment-295898048
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin if I'm correct you're the llvm/clang expert here, so maybe you have a solution.

I'm packaging `binder`, and the following are the [installation instructions](http://cppbinder.readthedocs.io/en/latest/install.html):

```sh
# Create build dir
mkdir $HOME/prefix && cd $HOME/prefix

# Clone  LLVM
git clone http://llvm.org/git/llvm.git llvm && cd llvm
git reset --hard origin/release_38

# Clone Clang
cd $HOME/prefix/llvm/tools
git clone http://llvm.org/git/clang.git clang
cd clang && git reset --hard origin/release_38


# Clone Clang extra tools
cd $HOME/prefix/llvm/tools/clang/tools
git clone http://llvm.org/git/clang-tools-extra.git extra

# Create symlink pointing to binder/src dir
ln -s $HOME/binder/binder $HOME/prefix/llvm/tools/clang/tools/extra/binder


# Create ``llvm/tools/clang/tools/extra/CMakeLists.txt`` file with content: ``add_subdirectory(binder)``
echo 'add_subdirectory(binder)' > $HOME/prefix/llvm/tools/clang/tools/extra/CMakeLists.txt

# Build Binder
mkdir $HOME/prefix/build && cd $HOME/prefix/build
cmake -G Ninja -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_EH=1 -DLLVM_ENABLE_RTTI=ON .. && ninja

# At this point, if all above steps is succeseful, binder should be at
# $HOME/prefix/build/bin/binder
```
Nixpkgs provides clang and llvm, and clang is also built with the extra tools if I am correct.
Here, though, they use the extra tools repo to build binder. Could you suggest a better way to build binder than to build clang again?

If I just run `cmake` like I have in the current expression I get the following error:
```
$ nix-build -A python.pkgs.binder 
these derivations will be built:
  /nix/store/417h1a5zkmjg26bxjnkvlkilj4rkh7g5-python2.7-binder-2017-03-27.drv
building path(s) ‘/nix/store/2xa90i07yvzf3jrzakgh9iw20r95bgwj-python2.7-binder-2017-03-27’
unpacking sources
unpacking source archive /nix/store/n2zfx0pg979sjqfg6nwv8nyim36mfsdc-binder
source root is binder/binder
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file binder/binder/util.hpp
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/2xa90i07yvzf3jrzakgh9iw20r95bgwj-python2.7-binder-2017-03-27/include -DCMAKE_INSTALL_LIBDIR=/nix/store/2xa90i07yvzf3jrzakgh9iw20r95bgwj-python2.7-binder-2017-03-27/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/2xa90i07yvzf3jrzakgh9iw20r95bgwj-python2.7-binder-2017-03-27/lib -DCMAKE_INSTALL_PREFIX=/nix/store/2xa90i07yvzf3jrzakgh9iw20r95bgwj-python2.7-binder-2017-03-27  
-- The C compiler identification is GNU 5.4.0
-- The CXX compiler identification is GNU 5.4.0
-- Check for working C compiler: /nix/store/dqfikdyxdrykwcbg1wp6nd725y0c7va4-gcc-wrapper-5.4.0/bin/gcc
-- Check for working C compiler: /nix/store/dqfikdyxdrykwcbg1wp6nd725y0c7va4-gcc-wrapper-5.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/dqfikdyxdrykwcbg1wp6nd725y0c7va4-gcc-wrapper-5.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/dqfikdyxdrykwcbg1wp6nd725y0c7va4-gcc-wrapper-5.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:8 (add_clang_executable):
  Unknown CMake command "add_clang_executable".


CMake Warning (dev) in CMakeLists.txt:
  No cmake_minimum_required command is present.  A line of code such as

    cmake_minimum_required(VERSION 3.7)

  should be added at the top of the file.  The version specified may be lower
  if you wish to support older CMake versions for this project.  For more
  information run "cmake --help-policy CMP0000".
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-python2.7-binder-2017-03-27.drv-0/binder/binder/build/CMakeFiles/CMakeOutput.log".
builder for ‘/nix/store/417h1a5zkmjg26bxjnkvlkilj4rkh7g5-python2.7-binder-2017-03-27.drv’ failed with exit code 1
error: build of ‘/nix/store/417h1a5zkmjg26bxjnkvlkilj4rkh7g5-python2.7-binder-2017-03-27.drv’ failed
```
