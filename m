From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build YouCompleteMe on Darwin
Date: Tue, 23 Aug 2016 14:52:18 +0000
Message-ID: <16212.c241757480@nixpkgs.nixlore.dev>
In-Reply-To: <16212@nixpkgs.nixlore.dev>
References: <16212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16212#issuecomment-241757480
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is fixed, but it broke again recently.
Same issue as #15085 but we use `llvmPackages_38`
```
...
[ 95%] Building CXX object ycm/CMakeFiles/ycm_core.dir/Utils.cpp.o
[ 96%] Building CXX object ycm/CMakeFiles/ycm_core.dir/versioning.cpp.o
[ 97%] Building CXX object ycm/CMakeFiles/ycm_core.dir/ycm_core.cpp.o
[ 98%] Building CXX object ycm/CMakeFiles/ycm_core.dir/ClangCompleter/CompilationDatabase.cpp.o
[100%] Building CXX object ycm/CMakeFiles/ycm_core.dir/ClangCompleter/ClangUtils.cpp.o
[100%] Linking CXX shared library /private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-vimplugin-youcompleteme-2016-07-23.drv-0/youcompleteme-9968a43/third_party/ycmd/ycm_core.so
Undefined symbols for architecture x86_64:
  "_clang_parseTranslationUnit2FullArgv", referenced from:
      YouCompleteMe::TranslationUnit::TranslationUnit(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&, std::__1::vector<UnsavedFile, std::__1::allocator<UnsavedFile> > const&, std::__1::vector<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > > const&, void*) in TranslationUnit.cpp.o
ld: symbol(s) not found for architecture x86_64
clang-3.8: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [ycm/CMakeFiles/ycm_core.dir/build.make:644: /private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-vimplugin-youcompleteme-2016-07-23.drv-0/youcompleteme-9968a43/third_party/ycmd/ycm_core.so] Error 1
make[2]: *** [CMakeFiles/Makefile2:143: ycm/CMakeFiles/ycm_core.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:155: ycm/CMakeFiles/ycm_core.dir/rule] Error 2
make: *** [Makefile:131: ycm_core] Error 2
builder for ‘/nix/store/9dvqnvhq90h7nb15wj2xvap4q4dskz43-vimplugin-youcompleteme-2016-07-23.drv’ failed with exit code 2
error: build of ‘/nix/store/9dvqnvhq90h7nb15wj2xvap4q4dskz43-vimplugin-youcompleteme-2016-07-23.drv’ failed
```
