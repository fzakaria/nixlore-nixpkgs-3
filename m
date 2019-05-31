From: "d3rped" <d3rped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] gmic_krita_qt: 2.3.6 -> 2.6.4
Date: Fri, 31 May 2019 00:36:56 +0000
Message-ID: <62270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62270
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update Krita's gmic "plugin"

###### Things done
Update version number and checksums.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
###### Things to do
- [ ] gmic_krita_qt fails to link against fftw.
If anyone has some time I would be happy about a few hints.

### Relevant Information:
**Error Message:**
```
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: CMakeFiles/gmic_krita_qt.dir/build/gmic/src/gmic.cpp.o: in function `_GLOBAL__sub_I_gmic.cpp':
gmic.cpp:(.text.startup+0x2): undefined reference to `fftw_init_threads'
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: CMakeFiles/gmic_krita_qt.dir/src/FilterSelector/FiltersModelReader.cpp.o: in function `_GLOBAL__sub_I_FiltersModelReader.cpp':
FiltersModelReader.cpp:(.text.startup+0x2f): undefined reference to `fftw_init_threads'
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: CMakeFiles/gmic_krita_qt.dir/src/CroppedImageListProxy.cpp.o: in function `_GLOBAL__sub_I_CroppedImageListProxy.cpp':
CroppedImageListProxy.cpp:(.text.startup+0x2b): undefined reference to `fftw_init_threads'
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: CMakeFiles/gmic_krita_qt.dir/src/CroppedActiveLayerProxy.cpp.o: in function `_GLOBAL__sub_I_CroppedActiveLayerProxy.cpp':
CroppedActiveLayerProxy.cpp:(.text.startup+0x2b): undefined reference to `fftw_init_threads'
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: CMakeFiles/gmic_krita_qt.dir/src/FilterSyncRunner.cpp.o: in function `_GLOBAL__sub_I_FilterSyncRunner.cpp':
FilterSyncRunner.cpp:(.text.startup+0x2f): undefined reference to `fftw_init_threads'
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: CMakeFiles/gmic_krita_qt.dir/src/FilterThread.cpp.o:FilterThread.cpp:(.text.startup+0x2f): more undefined references to `fftw_init_threads' follow
collect2: error: ld returned 1 exit status
```
This is quite weird as the previous version was also linked against this library as well.
**CMakeLists.txt file diff:**
```
  message(FATAL_ERROR "\nVersion numbers of files 'gmic.h' (" |	  message(FATAL_ERROR "\nVersion numbers of files 'gmic.h' ("
    add_definitions(-Dgmic_prelease=${PRERELEASE_DATE})	      |	    add_definitions(-Dgmic_prerelease="${PRERELEASE_DATE}")
add_definitions(-Dcimg_use_rng)				      <
							      >	SET(CMAKE_BUILD_WITH_INSTALL_RPATH TRUE)
							      >	SET(CMAKE_INSTALL_RPATH "$ORIGIN/")
							      >
							      >	    set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -s"
							      >	    if (WIN32)
							      >	        set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS}
							      >	    endif()
# qt5_create_translation(				      |	set(gmic_translation_files
#     qmic_qt_QM					      <
#     ${CMAKE_SOURCE_DIR}/translations			      <
#     ${gmic_qt_SRCS}					      <
#     translations/cs.ts				      <
#     translations/de.ts				      <
#     translations/es.ts				      <
#     translations/fr.ts				      <
#     translations/id.ts				      <
#     translations/it.ts				      <
#     translations/nl.ts				      <
#     translations/pl.ts				      <
#     translations/pt.ts				      <
#     translations/ru.ts				      <
#     translations/ua.ts				      <
#     translations/ja.ts				      <
#     translations/zh.ts				      <
# )							      <
qt5_add_translation(gmic_qt_QM				      <
							      >	)
							      >
							      >	set_source_files_properties(${gmic_translation_files} PROPERT
							      >
							      >	# qt5_create_translation(
							      >	#     qmic_qt_QM
							      >	#     ${CMAKE_SOURCE_DIR}/translations
							      >	#     ${gmic_qt_SRCS}
							      >	#     ${gmic_translation_files}
							      >	# )
							      >
							      >	qt5_add_translation(gmic_qt_QM
							      >	    ${gmic_translation_files}
							      >	    install(TARGETS gmic_gimp_qt RUNTIME DESTINATION bin)
							      >	    install(TARGETS gmic_krita_qt RUNTIME DESTINATION bin)
							      >	    install(TARGETS gmic_qt RUNTIME DESTINATION bin)
							      >
							      >	elseif (${GMIC_QT_HOST} STREQUAL "paintdotnet")
							      >
							      >	    set (gmic_qt_SRCS ${gmic_qt_SRCS} src/Host/PaintDotNet/ho
							      >	    add_definitions(-DGMIC_HOST=paintdotnet)
							      >	    add_executable(gmic_paintdotnet_qt ${gmic_qt_SRCS} ${gmic
							      >	    target_link_libraries(
							      >	      gmic_paintdotnet_qt
							      >	      PRIVATE
							      >	      ${gmic_qt_LIBRARIES}
							      >	      )
    message(FATAL_ERROR "GMIC_QT_HOST is not defined as gimp, |	    message(FATAL_ERROR "GMIC_QT_HOST is not defined as gimp,
```
The following two issues also apply to the previous version (so it's unlikely that they are relevant)
FFTW3 is found but there is no path or version number?
```
-- Found ZLIB: /nix/store/ynykygggqw7l6wy5cp45565c0phxh8kv-zlib-1.2.11/lib/libz.so (found version "1.2.11")
-- Found PNG: /nix/store/phv46yv3c6jraiv2aq6i1dgs9pjr3l8q-libpng-apng-1.6.37/lib/libpng.so (found version "1.6.37")
-- Found PkgConfig: /nix/store/cnxbsf7l63nzy1bssrllxc39lm9wys28-pkg-config-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found FFTW3
-- FFTW Found Version:
-- Found CURL: /nix/store/kzrl9md38ms37pay33kdi97rpcb099v1-curl-7.64.1/lib/libcurl.so (found version "7.64.1")
-- Found OpenMP_C: -fopenmp (found version "4.5")
-- Found OpenMP_CXX: -fopenmp (found version "4.5")
-- Found OpenMP: TRUE (found version "4.5")
```
Also `fftw` has the required libraries in it's lib folder and `fftw.dev` has the required header files.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62270
base-commit: 19195b212e78326f4308fd71914ce180c7553259
