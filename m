From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radare2 with Ghidra
Date: Fri, 01 May 2020 10:47:37 +0000
Message-ID: <86448.c622340842@nixpkgs.nixlore.dev>
In-Reply-To: <86448@nixpkgs.nixlore.dev>
References: <86448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86448#issuecomment-622340842
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this one:
```
$ git clone https://github.com/radareorg/r2ghidra-dec
$ cd r2ghidra-dec
$ git submodule update --init
$ cat > shell.nix <<EOF
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "env";
  buildInputs = [
    radare2
  ];
  nativeBuildInputs = [
    cmake bison flex
    pkgconfig
  ];
}
EOF
$ nix-shell
$ mkdir build
$ cd build
$ cmake ..
$ make -j$(nproc)
```
It still does not compile. I assume the radare2 version in our repos is too old:
```
/home/joerg/git/r2ghidra-dec/src/R2TypeFactory.cpp: In member function ‘Datatype* R2TypeFactory::queryR2(const string&, std::set<std::__cxx11::basic_string<char> >&)’:
/home/joerg/git/r2ghidra-dec/src/R2TypeFactory.cpp:157:8: error: ‘R_TYPE_TYPEDEF’ was not declared in this scope
  157 |   case R_TYPE_TYPEDEF:
      |        ^~~~~~~~~~~~~~
/home/joerg/git/r2ghidra-dec/src/R2Scope.cpp: In member function ‘virtual bool R2Scope::isNameUsed(const string&) const’:
/home/joerg/git/r2ghidra-dec/src/R2Scope.cpp:590:6: error: ‘r_anal_get_function_byname’ was not declared in this scope; did you mean ‘r_anal_get_function_at’?
  590 |  if (r_anal_get_function_byname(core->anal, name.c_str()))
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
      |      r_anal_get_function_at
make[2]: *** [CMakeFiles/core_ghidra.dir/build.make:132: CMakeFiles/core_ghidra.dir/src/R2TypeFactory.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/core_ghidra.dir/build.make:119: CMakeFiles/core_ghidra.dir/src/R2Scope.cpp.o] Error 1
make[2]: Leaving directory '/home/joerg/git/r2ghidra-dec/build'
make[1]: *** [CMakeFiles/Makefile2:145: CMakeFiles/core_ghidra.dir/all] Error 2
make[1]: Leaving directory '/home/joerg/git/r2ghidra-dec/build'
make: *** [Makefile:147: all] Error 2
make: Leaving directory '/home/joerg/git/r2ghidra-dec/build'
```
