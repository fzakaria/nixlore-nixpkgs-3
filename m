From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Mon, 06 May 2019 14:10:58 +0000
Message-ID: <60539.c489634889@nixpkgs.nixlore.dev>
In-Reply-To: <60539@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#issuecomment-489634889
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on Darwin:
```
[ 11%] Linking CXX shared library liblangutil.dylib
Undefined symbols for architecture x86_64:
  "dev::Exception::what() const", referenced from:
      vtable for langutil::InternalCompilerError in CharStream.cpp.o
      vtable for boost::exception_detail::clone_impl<langutil::InternalCompilerError> in CharStream.cpp.o
      vtable for langutil::FatalError in ErrorReporter.cpp.o
      vtable for langutil::Error in ErrorReporter.cpp.o
      vtable for boost::exception_detail::clone_impl<langutil::FatalError> in ErrorReporter.cpp.o
      vtable for langutil::Error in Exceptions.cpp.o
      vtable for langutil::InternalCompilerError in ParserBase.cpp.o
      ...
  "typeinfo for dev::Exception", referenced from:
      typeinfo for langutil::InternalCompilerError in CharStream.cpp.o
      typeinfo for langutil::FatalError in ErrorReporter.cpp.o
      typeinfo for langutil::Error in ErrorReporter.cpp.o
      typeinfo for langutil::Error in Exceptions.cpp.o
      typeinfo for langutil::InternalCompilerError in ParserBase.cpp.o
      typeinfo for langutil::InternalCompilerError in Scanner.cpp.o
      typeinfo for langutil::SemVerError in SemVerHandler.cpp.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [liblangutil/CMakeFiles/langutil.dir/build.make:224: liblangutil/liblangutil.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:222: liblangutil/CMakeFiles/langutil.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/hn7dilxz4ryrc22vbi7hfz12jxncy10h-solc-0.5.8.drv' failed with exit code 2
error: build of '/nix/store/hn7dilxz4ryrc22vbi7hfz12jxncy10h-solc-0.5.8.drv' failed
```
