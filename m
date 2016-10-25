From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Tue, 25 Oct 2016 15:43:16 +0000
Message-ID: <19859.c256073876@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256073876
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a `nix-shell -A boost160libcxx38`, I can reproduce one of the errors during the build.
As far as I can understand, the problem is that the $NIX_CXXSTDLIB_COMPILE flag seems to be not passed to compiler options.

This command fails:

```
[nix-shell:~/tmp/nix_irods/boost_1_60_0]$ "clang++" -c -x c++ -O3 -Wno-inline -Wall -pthread -fPIC -m64  -DBOOST_ALL_NO_LIB=1 -DBOOST_CHRONO_DYN_LINK=1 -DBOOST_CONTEXT_DYN_LINK=1 -DBOOST_COROUTINES_DYN_LINK=1 -DBOOST_COROUTINES_SOURCE -DBOOST_DISABLE_ASSERTS -DBOOST_SYSTEM_DYN_LINK=1 -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_THREAD_BUILD_DLL=1 -DBOOST_THREAD_POSIX -DBOOST_THREAD_USE_DLL=1 -DNDEBUG -I"." -o "bin.v2/libs/coroutine/build/clang-linux-3.8.1/release/threading-multi/posix/stack_traits.o" "libs/coroutine/src/posix/stack_traits.cpp" In file included from libs/coroutine/src/posix/stack_traits.cpp:19:
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:309:9: error: no member named 'signbit' in the global namespace
using ::signbit;
      ~~^
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:310:9: error: no member named 'fpclassify' in the global namespace; did you mean '__fpclassify'?
using ::fpclassify;
      ~~^
/nix/store/50xb5gyw4klzn6vwri1w30d1dv4iyjah-glibc-2.24-dev/include/bits/mathcalls.h:364:20: note: '__fpclassify' declared here
__MATHDECL_1 (int, __fpclassify,, (_Mdouble_ __value))
                   ^
In file included from libs/coroutine/src/posix/stack_traits.cpp:19:
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:311:9: error: no member named 'isfinite' in the global namespace
using ::isfinite;
      ~~^
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:314:9: error: no member named 'isnormal' in the global namespace
using ::isnormal;
      ~~^
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:315:9: error: no member named 'isgreater' in the global namespace
using ::isgreater;
      ~~^
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:316:9: error: no member named 'isgreaterequal' in the global namespace
using ::isgreaterequal;
      ~~^
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:317:9: error: no member named 'isless' in the global namespace
using ::isless;
      ~~^
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:318:9: error: no member named 'islessequal' in the global namespace
using ::islessequal;
      ~~^
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:319:9: error: no member named 'islessgreater' in the global namespace
using ::islessgreater;
      ~~^
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:320:9: error: no member named 'isunordered' in the global namespace
using ::isunordered;
      ~~^
/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/cmath:321:9: error: no member named 'isunordered' in the global namespace
using ::isunordered;
      ~~^
11 errors generated.

```

This one works (just added $NIX_CXXSTDLIB_COMPILE) :

```
[nix-shell:~/tmp/nix_irods/boost_1_60_0]$ "clang++" $NIX_CXXSTDLIB_COMPILE -c -x c++ -O3 -Wno-inline -Wall -pthread -fPIC -m64  -DBOOST_ALL_NO_LIB=1 -DBOOST_CHRONO_DYN_LINK=1 -DBOOST_CONTEXT_DYN_LINK=1 -DBOOST_COROUTINES_DYN_LINK=1 -DBOOST_COROUTINES_SOURCE -DBOOST_DISABLE_ASSERTS -DBOOST_SYSTEM_DYN_LINK=1 -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_THREAD_BUILD_DLL=1 -DBOOST_THREAD_POSIX -DBOOST_THREAD_USE_DLL=1 -DNDEBUG -I"." -o "bin.v2/libs/coroutine/build/clang-linux-3.8.1/release/threading-multi/posix/stack_traits.o" "libs/coroutine/src/posix/stack_traits.cpp"

[nix-shell:~/tmp/nix_irods/boost_1_60_0]$ 

```

It's just the path to the libcxx includes that is missing. Why does it occurs with clang > 3.7 ?

```
[nix-shell:~/tmp/nix_irods/boost_1_60_0]$ echo $NIX_CXXSTDLIB_COMPILE
-isystem /nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1
```

@copumpkin : thank you for the log, you have warnings that I don't have and vice versa. Unfortunately, your log does not show compilation commands like in my log (I think they are dumped only when errors occurs)
