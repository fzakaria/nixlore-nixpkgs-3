From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 04 Sep 2019 23:48:05 +0000
Message-ID: <65041.rc321023241@nixpkgs.nixlore.dev>
In-Reply-To: <65041.patch.ef8736e86e20@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.patch.ef8736e86e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r321023241
X-GitHub-Login: tscholak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -72,38 +136,57 @@ in buildPythonPackage rec {
> [...]
> +    # Other tests which have been disabled in previous nix derivations of pytorch.
> +    # --exclude dataloader sparse torch utils thd_distributed distributed cpp_extensions
> +    ;
> +  postInstall = ''
> +    mkdir $dev
> +    cp -r $out/${python.sitePackages}/torch/lib     $dev/lib
> +    cp -r $out/${python.sitePackages}/torch/include $dev/include
>    '';

Hi @stites!
I'm running into a new problem on `Darwin` when building hasktorch's `libtorch-ffi`:
```
Preprocessing test suite 'spec' for libtorch-ffi-1.1.0.0..
Building test suite 'spec' for libtorch-ffi-1.1.0.0..
[1 of 5] Compiling BackwardSpec     ( test/BackwardSpec.hs, dist/build/spec/spec-tmp/BackwardSpec.o ) [flags changed]
[2 of 5] Compiling BasicSpec        ( test/BasicSpec.hs, dist/build/spec/spec-tmp/BasicSpec.o ) [flags changed]
[3 of 5] Compiling CudaSpec         ( test/CudaSpec.hs, dist/build/spec/spec-tmp/CudaSpec.o ) [flags changed]
[4 of 5] Compiling MemorySpec       ( test/MemorySpec.hs, dist/build/spec/spec-tmp/MemorySpec.o ) [flags changed]
[5 of 5] Compiling Main             ( test/Spec.hs, dist/build/spec/spec-tmp/Main.o ) [flags changed]
Linking dist/build/spec/spec ...
running tests
Running 1 test suites...
Test suite spec: RUNNING...
dyld: Library not loaded: @rpath/libc10.dylib
  Referenced from: /private/tmp/nix-build-libtorch-ffi-1.1.0.0.drv-0/libtorch-ffi/dist/build/spec/spec
  Reason: image not found
Test suite spec: FAIL
Test suite logged to: dist/test/libtorch-ffi-1.1.0.0-spec.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/s6av6bgxnsf53n06ryxmc9ksajbwasvi-libtorch-ffi-1.1.0.0.drv' failed with exit code 1
error: build of '/nix/store/s6av6bgxnsf53n06ryxmc9ksajbwasvi-libtorch-ffi-1.1.0.0.drv' failed
```
I tried a bunch of things short of injecting the torch libs via `LD_LIBRARY_PATH`, but `libc10.dylib` remains to be the problem. I suspect it has to do with the fact that macOS has a weird lookup mechanism for these dylibs that needs additional build steps to work properly.
For instance, consider these lines in the MKL derivation: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/science/math/mkl/default.nix#L61-L71
As you can see, `install_name_tool` is applied to every dylib in the package.
See https://stackoverflow.com/questions/33991581/install-name-tool-to-update-a-executable-to-search-for-dylib-in-mac-os-x for more information.
