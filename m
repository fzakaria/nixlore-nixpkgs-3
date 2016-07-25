From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vtk: 5.10.1 -> 7.0.0
Date: Mon, 25 Jul 2016 08:45:46 +0000
Message-ID: <17246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17246
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @viric @bbenoist 

**Pay attention:** it doesn't compile. The vtk compilation chain starts by building a library (`libvtksys-7.0.so.1`) and tool (`vtkHashSource`) that depends on this library. Later, the compilation chain uses the tool but this results in an error:

```
[ 47%] Built target vtkIOLegacy
Scanning dependencies of target vtkHashSource
[ 47%] Building CXX object Utilities/HashSource/CMakeFiles/vtkHashSource.dir/vtkHashSource.cxx.o
[ 47%] Linking CXX executable ../../bin/vtkHashSource-7.0
[ 47%] Built target vtkHashSource
[ 47%] Generating vtkSocketCommunicatorHash.h
../../bin/vtkHashSource-7.0: error while loading shared libraries: libvtksys-7.0.so.1: cannot open shared object file: No such file or directory
make[2]: *** [Parallel/Core/CMakeFiles/vtkParallelCore.dir/build.make:63: Parallel/Core/vtkSocketCommunicatorHash.h] Error 127
```

I can see earlier warnings:

```
[  1%] Building CXX object Utilities/KWSys/vtksys/CMakeFiles/vtksys.dir/SystemInformation.cxx.o
[  1%] Linking CXX shared library ../../../lib/libvtksys-7.0.so
[  1%] Built target vtksys
[  1%] Generating vtkUnicodeCaseFoldData.h
[  7%] Linking CXX shared library ../../lib/libvtkCommonMisc-7.0.so
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: warning: libvtksys-7.0.so.1, needed by ../../lib/libvtkCommonCore-7.0.so.1, not found (try using -rpath or -rpath-link)
[  7%] Linking CXX shared library ../../lib/libvtkCommonTransforms-7.0.so
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: warning: libvtksys-7.0.so.1, needed by ../../lib/libvtkCommonCore-7.0.so.1, not found (try using -rpath or -rpath-link)
[  7%] Built target vtkCommonTransforms
```

The vtkHashSource tool has this [CMakeLists.txt](https://gitlab.kitware.com/vtk/vtk/blob/master/Utilities/HashSource/CMakeLists.txt):

```
vtk_module_export_info()

# This executable is only run from the build tree so we do not need a
# launcher for it and should always use the RPATH to find shared libs.
SET(CMAKE_SKIP_RPATH 0)

IF(NOT CMAKE_CROSSCOMPILING)
  ADD_EXECUTABLE(vtkHashSource vtkHashSource.cxx)
  TARGET_LINK_LIBRARIES(vtkHashSource vtksys)
  vtk_compile_tools_target(vtkHashSource)
ENDIF()
```

Can somebody help me please?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17246
base-commit: 47024938a2ef8c0d6821e7998dee062b430aebf0
