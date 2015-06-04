From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CMake fails on OS X 10.10 (GTK2)
Date: Thu, 04 Jun 2015 02:38:01 +0000
Message-ID: <8165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8165
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it seems to be looking for GTK2?
```
g++  -framework CoreFoundation  -I/private/var/folders/l6/2mfycgzj7r1gm9kp1ck8btb00000gn/T/nix-build-cmake-3.2.2.drv-0/cmake-3.2.2/Bootstrap.cmk -I/private/var/folders/l6/2mfycgzj7r1gm9kp1ck8btb00000gn/T/nix-build-cmake-3.2.2.drv-0/cmake-3.2.2/Source   -I/private/var/folders/l6/2mfycgzj7r1gm9kp1ck8btb00000gn/T/nix-build-cmake-3.2.2.drv-0/cmake-3.2.2/Bootstrap.cmk  cmake.o cmakemain.o cmcmd.o cmCommandArgumentLexer.o cmCommandArgumentParser.o cmCommandArgumentParserHelper.o cmCPackPropertiesGenerator.o cmDefinitions.o cmDepends.o cmDependsC.o cmDocumentationFormatter.o cmPolicies.o cmProperty.o cmPropertyMap.o cmPropertyDefinition.o cmPropertyDefinitionMap.o cmMakeDepend.o cmMakefile.o cmExportFileGenerator.o cmExportInstallFileGenerator.o cmExportTryCompileFileGenerator.o cmExportSet.o cmExportSetMap.o cmInstallDirectoryGenerator.o cmGeneratedFileStream.o cmGeneratorTarget.o cmGeneratorExpressionDAGChecker.o cmGeneratorExpressionEvaluator.o cmGeneratorExpressionLexer.o cmGeneratorExpressionParser.o cmGeneratorExpression.o cmGlobalGenerator.o cmLocalGenerator.o cmInstalledFile.o cmInstallGenerator.o cmInstallExportGenerator.o cmInstallFilesGenerator.o cmInstallScriptGenerator.o cmInstallTargetGenerator.o cmScriptGenerator.o cmSourceFile.o cmSourceFileLocation.o cmSystemTools.o cmTestGenerator.o cmVersion.o cmFileTimeComparison.o cmGlobalUnixMakefileGenerator3.o cmLocalUnixMakefileGenerator3.o cmMakefileExecutableTargetGenerator.o cmMakefileLibraryTargetGenerator.o cmMakefileTargetGenerator.o cmMakefileUtilityTargetGenerator.o cmOSXBundleGenerator.o cmNewLineStyle.o cmBootstrapCommands1.o cmBootstrapCommands2.o cmCommandsForBootstrap.o cmTarget.o cmTest.o cmCustomCommand.o cmCustomCommandGenerator.o cmCacheManager.o cmListFileCache.o cmComputeLinkDepends.o cmComputeLinkInformation.o cmOrderDirectories.o cmComputeTargetDepends.o cmComputeComponentGraph.o cmExprLexer.o cmExprParser.o cmExprParserHelper.o cmGlobalNinjaGenerator.o cmLocalNinjaGenerator.o cmNinjaTargetGenerator.o cmNinjaNormalTargetGenerator.o cmNinjaUtilityTargetGenerator.o cmListFileLexer.o Directory.o EncodingCXX.o FStream.o Glob.o RegularExpression.o SystemTools.o EncodingC.o ProcessUNIX.o String.o System.o -o cmake
loading initial cache file /private/var/folders/l6/2mfycgzj7r1gm9kp1ck8btb00000gn/T/nix-build-cmake-3.2.2.drv-0/cmake-3.2.2/Bootstrap.cmk/InitialCacheFlags.cmake
-- The C compiler identification is AppleClang 6.1.0.6020053
-- The CXX compiler identification is AppleClang 6.1.0.6020053
-- Check for working C compiler: /nix/store/605hkq14md2zmm1r2jbf16dv5fhifbhl-clang-wrapper-9.9.9/bin/gcc
-- Check for working C compiler: /nix/store/605hkq14md2zmm1r2jbf16dv5fhifbhl-clang-wrapper-9.9.9/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/605hkq14md2zmm1r2jbf16dv5fhifbhl-clang-wrapper-9.9.9/bin/g++
-- Check for working CXX compiler: /nix/store/605hkq14md2zmm1r2jbf16dv5fhifbhl-clang-wrapper-9.9.9/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Looking for unsetenv
-- Looking for unsetenv - found
-- Looking for environ
-- Looking for environ - not found
-- Checking whether header cstdio is available
-- Checking whether header cstdio is available - yes
-- Checking for Large File Support
-- Checking for Large File Support - yes
-- Checking whether STL classes are in std namespace
-- Checking whether STL classes are in std namespace - yes
-- Checking whether ANSI stream headers are available
-- Checking whether ANSI stream headers are available - yes
-- Checking whether ANSI streams are in std namespace
-- Checking whether ANSI streams are in std namespace - yes
-- Checking whether ANSI string stream is available
-- Checking whether ANSI string stream is available - yes
-- Checking whether header cstddef is available
-- Checking whether header cstddef is available - yes
-- Checking whether stl string has operator!= for char*
-- Checking whether stl string has operator!= for char* - yes
-- Checking whether stl has iterator_traits
-- Checking whether stl has iterator_traits - yes
-- Checking whether stl has standard template allocator
-- Checking whether stl has standard template allocator - yes
-- Checking for rebind member of stl allocator
-- Checking for rebind member of stl allocator - yes
-- Checking for non-standard argument to stl allocator<>::max_size
-- Checking for non-standard argument to stl allocator<>::max_size - no
-- Checking whether stl containers support allocator objects.
-- Checking whether stl containers support allocator objects. - yes
-- Checking whether ios has binary openmode
-- Checking whether ios has binary openmode - yes
-- Checking whether "<>" is needed for template friends
-- Checking whether "<>" is needed for template friends - yes
-- Checking for member template support
-- Checking for member template support - yes
-- Checking for standard template specialization syntax
-- Checking for standard template specialization syntax - yes
-- Checking whether argument dependent lookup is supported
-- Checking whether argument dependent lookup is supported - yes
-- Checking whether struct stat has st_mtim member
-- Checking whether struct stat has st_mtim member - no
-- Checking whether C++ compiler has 'long long'
-- Checking whether C++ compiler has 'long long' - yes
-- Checking whether C++ compiler has '__int64'
-- Checking whether C++ compiler has '__int64' - no
-- Checking for C type size macros
-- Checking for C type size macros - compiled
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of char
-- Check size of char - done
-- Check size of __int64
-- Check size of __int64 - failed
-- Checking whether char is signed
-- Checking whether char is signed - yes
-- Checking whether wstring is available
-- Checking whether wstring is available - yes
-- Checking if istream supports long long
-- Checking if istream supports long long - yes
-- Checking if ostream supports long long
-- Checking if ostream supports long long - yes
-- Checking whether C compiler has ptrdiff_t in stddef.h
-- Checking whether C compiler has ptrdiff_t in stddef.h - yes
-- Checking whether C compiler has ssize_t in unistd.h
-- Checking whether C compiler has ssize_t in unistd.h - yes
-- Checking whether CXX compiler has setenv
-- Checking whether CXX compiler has setenv - yes
-- Checking whether CXX compiler has unsetenv
-- Checking whether CXX compiler has unsetenv - yes
-- Checking whether CXX compiler has environ in stdlib.h
-- Checking whether CXX compiler has environ in stdlib.h - no
-- Checking whether CXX compiler has utimes
-- Checking whether CXX compiler has utimes - yes
-- Checking whether CXX compiler has utimensat
-- Checking whether CXX compiler has utimensat - no
-- Looking for include files sys/types.h, ifaddrs.h
-- Looking for include files sys/types.h, ifaddrs.h - found
-- Checking whether CXX compiler has rlimit64
-- Checking whether CXX compiler has rlimit64 - no
-- Checking whether CXX compiler has atol
-- Checking whether CXX compiler has atol - yes
-- Checking whether CXX compiler has atoll
-- Checking whether CXX compiler has atoll - yes
-- Checking whether CXX compiler has _atoi64
-- Checking whether CXX compiler has _atoi64 - no
-- Looking for C++ include execinfo.h
-- Looking for C++ include execinfo.h - found
-- Checking whether backtrace works with this C++ compiler
-- Checking whether backtrace works with this C++ compiler - yes
-- Looking for C++ include dlfcn.h
-- Looking for C++ include dlfcn.h - found
-- Checking whether dladdr works with this C++ compiler
-- Checking whether dladdr works with this C++ compiler - yes
-- Looking for C++ include cxxabi.h
-- Looking for C++ include cxxabi.h - found
-- Checking whether cxxabi works with this C++ compiler
-- Checking whether cxxabi works with this C++ compiler - yes
-- Using system-installed BZIP2
-- Using system-installed CURL
-- Using system-installed EXPAT
-- Using system-installed FORM
-- Using system-installed LIBARCHIVE
-- Using system-installed LIBLZMA
-- Using system-installed ZLIB
-- Found ZLIB: /nix/store/nrsbspwmpknqrm3jysbplvh893s3ynmf-zlib-1.2.8/lib/libz.dylib (found version "1.2.8") 
-- Found CURL: /nix/store/6ypmi133sw1sdq869ar4l5zgyiax6v0l-curl-7.42.1/lib/libcurl.dylib (found version "7.42.1") 
-- Found BZip2: /nix/store/g8glmfd3b5h60f65vsqgx1k14gyrmwdx-bzip2-1.0.6/lib/libbz2.a (found version "1.0.6") 
-- Looking for BZ2_bzCompressInit in /nix/store/g8glmfd3b5h60f65vsqgx1k14gyrmwdx-bzip2-1.0.6/lib/libbz2.a
-- Looking for BZ2_bzCompressInit in /nix/store/g8glmfd3b5h60f65vsqgx1k14gyrmwdx-bzip2-1.0.6/lib/libbz2.a - found
-- Looking for lzma_auto_decoder in /nix/store/zlhm90mimdv2faxsj0q0hn34rwjwmw6h-xz-5.2.1/lib/liblzma.dylib
-- Looking for lzma_auto_decoder in /nix/store/zlhm90mimdv2faxsj0q0hn34rwjwmw6h-xz-5.2.1/lib/liblzma.dylib - found
-- Looking for lzma_easy_encoder in /nix/store/zlhm90mimdv2faxsj0q0hn34rwjwmw6h-xz-5.2.1/lib/liblzma.dylib
-- Looking for lzma_easy_encoder in /nix/store/zlhm90mimdv2faxsj0q0hn34rwjwmw6h-xz-5.2.1/lib/liblzma.dylib - found
-- Looking for lzma_lzma_preset in /nix/store/zlhm90mimdv2faxsj0q0hn34rwjwmw6h-xz-5.2.1/lib/liblzma.dylib
-- Looking for lzma_lzma_preset in /nix/store/zlhm90mimdv2faxsj0q0hn34rwjwmw6h-xz-5.2.1/lib/liblzma.dylib - found
-- Found LibLZMA: /nix/store/zlhm90mimdv2faxsj0q0hn34rwjwmw6h-xz-5.2.1/include (found version "5.2.1") 
-- Found LibArchive: /nix/store/m15pr127xapd5lri2p1s262g8limx5qj-libarchive-3.1.2/lib/libarchive.dylib (found suitable version "3.1.2", minimum required is "3.0.0") 
-- Found EXPAT: /nix/store/jd4fkwdkl5pimmwx9gzf5r3hmjvwlrfl-expat-2.1.0/lib/libexpat.dylib (found version "2.1.0") 
-- Looking for cbreak in /usr/lib/libncurses.dylib
-- Looking for cbreak in /usr/lib/libncurses.dylib - found
-- Looking for elf.h
-- Looking for elf.h - not found
-- Looking for a Fortran compiler
-- Looking for a Fortran compiler - NOTFOUND
-- Forcing CTEST_TEST_CPACK=OFF on OSX < 10.4
-- OSX_VERSION=''
-- Performing Test run_pic_test
-- Performing Test run_pic_test - Success
CMake Error at Modules/FindGTK2.cmake:181 (file):
  file STRINGS file
  "/Library/Frameworks/Gtk.framework/Headers/gtk/gtk/gtkversion.h" cannot be
  read.
Call Stack (most recent call first):
  Modules/FindGTK2.cmake:817 (_GTK2_GET_VERSION)
  Tests/CMakeLists.txt:1254 (find_package)


-- Configuring incomplete, errors occurred!
See also "/private/var/folders/l6/2mfycgzj7r1gm9kp1ck8btb00000gn/T/nix-build-cmake-3.2.2.drv-0/cmake-3.2.2/CMakeFiles/CMakeOutput.log".
See also "/private/var/folders/l6/2mfycgzj7r1gm9kp1ck8btb00000gn/T/nix-build-cmake-3.2.2.drv-0/cmake-3.2.2/CMakeFiles/CMakeError.log".
---------------------------------------------
Error when bootstrapping CMake:
Problem while running initial CMake
---------------------------------------------
builder for ‘/nix/store/lygpl47chsz6fny9fnfinnd4aig361d5-cmake-3.2.2.drv’ failed with exit code 11
```
And, I thought, well, missing dependency? I’ll install GTK. But then GTK depends on CMake, so I’m at a loss.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8165
