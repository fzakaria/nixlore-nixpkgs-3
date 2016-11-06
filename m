From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtags: fix darwin build
Date: Sun, 06 Nov 2016 09:08:25 +0000
Message-ID: <20191.rc86681899@nixpkgs.nixlore.dev>
In-Reply-To: <20191.rc86669943@nixpkgs.nixlore.dev>
References: <20191@nixpkgs.nixlore.dev> <20191.rc86669943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20191#discussion_r86681899
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rtags/default.nix b/pkgs/development/tools/rtags/default.nix
> @@ -1,14 +1,20 @@
> [...]
> +  buildInputs = [ cmake llvmPackages.llvm openssl llvmPackages.clang emacs ]
> +    ++ lib.optional stdenv.isDarwin apple_sdk.sdk;
>  
>    preConfigure = ''
> -    export LIBCLANG_CXXFLAGS="-isystem ${llvmPackages.clang.cc}/include $(llvm-config --cxxflags)" \
> -           LIBCLANG_LIBDIR="${llvmPackages.clang.cc}/lib"
> +    export LIBCLANG_CXXFLAGS="-isystem ${llvmPackages.clang.cc}/include $(llvm-config --cxxflags) " \
> +

For reference, on NixOS:

```
[ 83%] Linking CXX executable ../bin/rc
/nix/store/d61gfhj50bfrrlvp4jzdxmsap3izsvyc-binutils-2.27/bin/ld: cannot find -lclang
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/rc.dir/build.make:100: bin/rc] Error 1
make[1]: *** [CMakeFiles/Makefile2:196: src/CMakeFiles/rc.dir/all] Error 2
make: *** [Makefile:128: all] Error 2
builder for ‘/nix/store/r3303lg4cpnphdc0rdq23whhkniqvhv7-rtags-2.3.drv’ failed with exit code 2
error: build of ‘/nix/store/r3303lg4cpnphdc0rdq23whhkniqvhv7-rtags-2.3.drv’ failed
```
