From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Tue, 30 Jul 2019 20:25:41 +0000
Message-ID: <65567.rc308926144@nixpkgs.nixlore.dev>
In-Reply-To: <65567.rc308519469@nixpkgs.nixlore.dev>
References: <65567@nixpkgs.nixlore.dev> <65567.rc308519469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567#discussion_r308926144
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/diasurgical/devilutionX.git";
> +    inherit rev;
> +    sha256 = "0s812km118qq5pzlzvzfndvag0mp6yzvm69ykc97frdiq608zw4f";
> +  };
> +
> +  NIX_CFLAGS_COMPILE = "-I${SDL2_ttf}/include/SDL2";

I was getting this error:
```
[ 74%] Building CXX object CMakeFiles/devilution.dir/Source/wave.cpp.o
[ 75%] Linking CXX static library libdevilution.a
[ 75%] Built target devilution
Scanning dependencies of target devilutionx
[ 76%] Building CXX object CMakeFiles/devilutionx.dir/SourceX/miniwin/misc.cpp.o
[ 76%] Building CXX object CMakeFiles/devilutionx.dir/SourceX/dx.cpp.o
[ 77%] Building CXX object CMakeFiles/devilutionx.dir/SourceX/miniwin/misc_io.cpp.o
[ 78%] Building CXX object CMakeFiles/devilutionx.dir/SourceX/miniwin/misc_msg.cpp.o
In file included from /build/source/SourceX/miniwin/misc.cpp:7:0:
/build/source/SourceX/DiabloUI/diabloui.h:4:10: fatal error: SDL_ttf.h: No such file or directory
 #include <SDL_ttf.h>
          ^~~~~~~~~~~
compilation terminated.
```
I've searched a bit in other packages and I've come up with this solution... I don't use C++, but it seems like the header of SDL2_ttf was not seen by the compiler, and this flag solves it.

I'd be happy to use a different solution.
