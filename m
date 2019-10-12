From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator 4.9.1 -> 4.10.0
Date: Sat, 12 Oct 2019 09:53:22 +0000
Message-ID: <70573.c541308626@nixpkgs.nixlore.dev>
In-Reply-To: <70573@nixpkgs.nixlore.dev>
References: <70573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70573#issuecomment-541308626
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang is critical in sense that without it qtcreator becoming just text editor, i.e. no code completion, no symbol searches etc. Qt team manages there own repos of llvm, clang+clang-tools-extra+clazy is just one repository with submodules, so i don't think we need to turn it optional.

Now to part how i was figuring out what to do:
1) Changed version and hash and just tried to build it, saw some patches no longer applying cause they was included in new release.
2) Removed patches that was included and tried to build again, saw several linking errors like:
```
undefined reference to typeinfo for clang::tooling::CompilationDatabase
```
3) After googling found out that if you mix `no-rtti` libraries with `rtti` libraries there is similar linker errors, after that read manuals about `rtti` to figure out why it is needed. In short qtcreator need it cause there is some `dynamic_cast` in code. Added flag to disable it only for modules that are linking with llvm.
4) Somewhere in 3 found out that there is new variable `LIBTOOLING_LIBS` was introduced, added it to substitutions to found correct clang libraries
5) Compilation was successful, so i opened up test project in qtcreator only to see that clang code model fails to find clang includes.
6) After some code inspection i found out that qtcreator searches for includes in directory that is bundled with it, to make it so system clang don't interfere with search pathes there is method in code `removeClangSystemHeaderPaths(builtInHeaderPaths);`. In our case we want qtcreator to search for clang system include, so i removed it.
7) Recompiled and tested that now qtcreator and code_model is working as expected: code completion working, clazy and clang-tidy analysis running and reporting results, project compiles with both gcc and clang compilers. Little side note: it was necessary to modify kits and choose `-wraped` versions of compilers.
