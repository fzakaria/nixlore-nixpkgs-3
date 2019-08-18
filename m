From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itk: 5.0.0 -> 5.0.1
Date: Sun, 18 Aug 2019 10:32:28 +0000
Message-ID: <66567.c522309778@nixpkgs.nixlore.dev>
In-Reply-To: <66567@nixpkgs.nixlore.dev>
References: <66567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66567#issuecomment-522309778
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting closer on macos now we're including `tcl` and `tk`:

```
  [ 97%] Built target SimpleITKLuaModule_LUA
  [ 97%] Swig source to generate TCL wrapping
  Scanning dependencies of target SimpleITKTclsh
  [ 97%] Building CXX object Wrapping/Tcl/CMakeFiles/SimpleITKTclsh.dir/SimpleITKTCL_wrap.cxx.o
  [ 97%] Linking CXX executable bin/SimpleITKTclsh
  ld: framework not found tcl
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
  make[2]: *** [Wrapping/Tcl/CMakeFiles/SimpleITKTclsh.dir/build.make:555: Wrapping/Tcl/bin/SimpleITKTclsh] Error 1
  make[1]: *** [CMakeFiles/Makefile2:2554: Wrapping/Tcl/CMakeFiles/SimpleITKTclsh.dir/all] Error 2
  make: *** [Makefile:152: all] Error 2
```

I'm trying a rebuild right now with `darwin.apple_sdk.frameworks.Tcl` included...
