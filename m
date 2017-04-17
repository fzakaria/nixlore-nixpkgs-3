From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dale: init at 20170416
Date: Mon, 17 Apr 2017 01:38:01 +0000
Message-ID: <24941.c294387609@nixpkgs.nixlore.dev>
In-Reply-To: <24941@nixpkgs.nixlore.dev>
References: <24941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24941#issuecomment-294387609
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the Darwin port, here is an excerpt from the CI log, in case someone can make any sense out of it:
```
[ 73%] Linking CXX executable dalec
clang-4.0: warning: argument unused during compilation: '-ansi' [-Wunused-command-line-argument]
Undefined symbols for architecture x86_64:
  "_ffi_call", referenced from:
      llvm::Interpreter::callExternalFunction(llvm::Function*, std::__1::vector<llvm::GenericValue, std::__1::allocator<llvm::GenericValue> > const&) in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
  "_ffi_prep_cif", referenced from:
      llvm::Interpreter::callExternalFunction(llvm::Function*, std::__1::vector<llvm::GenericValue, std::__1::allocator<llvm::GenericValue> > const&) in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
  "_ffi_type_double", referenced from:
      llvm::Interpreter::callExternalFunction(llvm::Function*, std::__1::vector<llvm::GenericValue, std::__1::allocator<llvm::GenericValue> > const&) in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
  "_ffi_type_float", referenced from:
      llvm::Interpreter::callExternalFunction(llvm::Function*, std::__1::vector<llvm::GenericValue, std::__1::allocator<llvm::GenericValue> > const&) in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
      l_switch.table in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
  "_ffi_type_pointer", referenced from:
      llvm::Interpreter::callExternalFunction(llvm::Function*, std::__1::vector<llvm::GenericValue, std::__1::allocator<llvm::GenericValue> > const&) in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
  "_ffi_type_sint16", referenced from:
      l_switch.table in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
  "_ffi_type_sint32", referenced from:
      l_switch.table in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
  "_ffi_type_sint64", referenced from:
      l_switch.table in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
  "_ffi_type_sint8", referenced from:
      l_switch.table in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
  "_ffi_type_void", referenced from:
      llvm::Interpreter::callExternalFunction(llvm::Function*, std::__1::vector<llvm::GenericValue, std::__1::allocator<llvm::GenericValue> > const&) in libLLVMInterpreter.a(ExternalFunctions.cpp.o)
ld: symbol(s) not found for architecture x86_64
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/dalec.dir/build.make:2955: dalec] Error 1
make[1]: *** [CMakeFiles/Makefile2:1690: CMakeFiles/dalec.dir/all] Error 2
make: *** [Makefile:128: all] Error 2
builder for ‘/nix/store/bbyx0hy95shg0ly6wpv9n1549l8nni3z-dale-0.1.drv’ failed with exit code 2
```
On the other hand, it may be due to a more "global" issue. Supposedly with LLVM.
