From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 16 Nov 2020 11:47:12 +0000
Message-ID: <64319.rc524175075@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc523931538@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc523931538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524175075
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/flags.nix b/pkgs/development/interpreters/cling/flags.nix
> @@ -0,0 +1,28 @@
> [...]
> +  "-nostdinc++"
> +  "-I" "${cling}/include"
> +  "-I" "${glibc.dev}/include"
> +  "-I" "${llvmPackages_5.libcxx}/include/c++/v1"
> +  "-I" "${cling}/lib/clang/5.0.2/include"
> +  "-L" "${cling}/lib"
> +  "-L" "${llvmPackages_5.libcxx}/lib"
> +  "-l" "${llvmPackages_5.libcxx}/lib/libc++.so"

> Sp NixOS uses libc++?

Nix can provide pretty much any version you like of the standard libraries. I'm passing `-nostdinc` and `-nostdinc++` so that I can precisely control what gets passed in. In the code I linked, I pass `-I` flags with GNU libc and LLVM 5 libc++, plus a few others.

> What is the error message you see without `-l libc++.so`? Does it mention "missing symbol XYZ"?

I get a bunch of them saying "symbol unresolved while linking," see here:

Error messages
```
IncrementalExecutor::executeFunction: symbol '_ZNSt3__15ctypeIcE2idE' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::ctype<char>::id
Maybe you need to load the corresponding shared library?
IncrementalExecutor::executeFunction: symbol '_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryC1ERS3_' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::basic_ostream<char, std::__1::char_traits<char> >::sentry::sentry(std::__1::basic_ostream<char, std::__1::char_traits<char> >&)
Maybe you need to load the corresponding shared library?
IncrementalExecutor::executeFunction: symbol '_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6__initEmc' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >::__init(unsigned long, char)
Maybe you need to load the corresponding shared library?
IncrementalExecutor::executeFunction: symbol '_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::basic_ostream<char, std::__1::char_traits<char> >::sentry::~sentry()
Maybe you need to load the corresponding shared library?
IncrementalExecutor::executeFunction: symbol '_ZNKSt3__16locale9use_facetERNS0_2idE' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::locale::use_facet(std::__1::locale::id&) const
Maybe you need to load the corresponding shared library?
IncrementalExecutor::executeFunction: symbol '_ZNSt3__16localeD1Ev' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::locale::~locale()
Maybe you need to load the corresponding shared library?
IncrementalExecutor::executeFunction: symbol '_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >::~basic_string()
Maybe you need to load the corresponding shared library?
IncrementalExecutor::executeFunction: symbol '_ZNSt3__14coutE' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::cout
Maybe you need to load the corresponding shared library?
IncrementalExecutor::executeFunction: symbol '_ZNKSt3__18ios_base6getlocEv' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::ios_base::getloc() const
Maybe you need to load the corresponding shared library?
IncrementalExecutor::executeFunction: symbol '_ZNSt3__18ios_base5clearEj' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::ios_base::clear(unsigned int)
Maybe you need to load the corresponding shared library?
IncrementalExecutor::executeFunction: symbol '_ZNSt3__18ios_base33__set_badbit_and_consider_rethrowEv' unresolved while linking [cling interface function]!
You are probably missing the definition of std::__1::ios_base::__set_badbit_and_consider_rethrow()
Maybe you need to load the corresponding shared library?
```
> What does this show:

Picking a random symbol from the errors:
```
[cling]$ #include <iostream>
[cling]$ #include <dlfcn.h>
[cling]$ dlsym(0, "_ZNSt3__15ctypeIcE2idE")
(void *) nullptr
```
After attaching GDB to the process, I see libc but not libc++ present. But maybe my `dlsym` call didn't work.

GDB output
```
(gdb) info sharedlibrary
From                To                  Syms Read   Shared Object Library
0x00007fb945eb75a0  0x00007fb945ec5dd1  Yes (*)     /nix_frozen/store/kng3jbgmpdl8g26jjw2bwy19djffna5s-glibc-2.30/lib/libpthread.so.0
0x00007fb945ea93a0  0x00007fb945eac14c  Yes (*)     /nix_frozen/store/kng3jbgmpdl8g26jjw2bwy19djffna5s-glibc-2.30/lib/librt.so.1
0x00007fb945ea3120  0x00007fb945ea3dd5  Yes (*)     /nix_frozen/store/kng3jbgmpdl8g26jjw2bwy19djffna5s-glibc-2.30/lib/libdl.so.2
0x00007fb945e49ce0  0x00007fb945e849f8  Yes (*)     /nix_frozen/store/42d5bjsnjwkwwr8b9ri1m0wkaw6gdhw5-ncurses-6.1-20190112/lib/libncursesw.so.6
0x00007fb945e17310  0x00007fb945e27cfa  Yes (*)     /nix_frozen/store/rfrn71d1dy43cw1gg6pm7xj72p37dd5z-zlib-1.2.11/lib/libz.so.1
0x00007fb945cde1d0  0x00007fb945d74e12  Yes (*)     /nix_frozen/store/kng3jbgmpdl8g26jjw2bwy19djffna5s-glibc-2.30/lib/libm.so.6
0x00007fb945cbb2e0  0x00007fb945ccbb9d  Yes (*)     /nix_frozen/store/kng3jbgmpdl8g26jjw2bwy19djffna5s-glibc-2.30/lib/libgcc_s.so.1
0x00007fb945b1b340  0x00007fb945c5e18b  Yes (*)     /nix_frozen/store/kng3jbgmpdl8g26jjw2bwy19djffna5s-glibc-2.30/lib/libc.so.6
0x00007fb945ed5090  0x00007fb945ef2b90  Yes (*)     /nix_frozen/store/kng3jbgmpdl8g26jjw2bwy19djffna5s-glibc-2.30/lib/ld-linux-x86-64.so.2
```
