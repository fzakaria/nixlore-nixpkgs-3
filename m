From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Tue, 25 Oct 2016 19:29:15 +0000
Message-ID: <19859.c256150572@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256150572
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that I found something!
I isolated a part of the build to reproduce the problem and I think it has to do with the order of the options.
It looks like clang 3.8 does not act the same way as clang 3.7 regarding the place of the `-isystem {libcxx}/include/c++/v1` option

Here is a command issued by the clang wrapper, that fails:

```
/nix/store/ivxv157mcimqkqyvqkdgmrvz2l18zqjw-clang-3.8.1/bin/clang++ -c -x c++ -O4 -Wno-inline -Wall -pthread -fPIC -m64 -DBOOST_ALL_NO_LIB=1 -DBOOST_CHRONO_DYN_LINK=1 -DBOOST_CONTEXT_DYN_LINK=1 -DBOOST_COROUTINES_DYN_LINK=1 -DBOOST_COROUTINES_SOURCE -DBOOST_DISABLE_ASSERTS -DBOOST_SYSTEM_DYN_LINK=1 -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_THREAD_BUILD_DLL=1 -DBOOST_THREAD_POSIX -DBOOST_THREAD_USE_DLL=1 -DNDEBUG -I. libs/coroutine/src/posix/stack_traits.cpp -B/nix/store/ivxv157mcimqkqyvqkdgmrvz2l18zqjw-clang-3.8.1/lib -B/nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/ -idirafter /nix/store/50xb5gyw4klzn6vwri1w30d1dv4iyjah-glibc-2.24-dev/include -idirafter '/nix/store/ivxv157mcimqkqyvqkdgmrvz2l18zqjw-clang-3.8.1/lib/gcc/*/*/include-fixed' -B/nix/store/79rdy3pda2zz8wym9gz6pkrmj5mgv72j-clang-wrapper-3.8.1/bin/ -isystem /nix/store/x16gqmbzj7bfrkd8a7gz2ld4f0k0i5lx-expat-2.2.0-dev/include -isystem /nix/store/mc93jj2wcg0i1kdk54gkcmv80wnj790v-zlib-1.2.8-dev/include -isystem /nix/store/ckninlzl238f017r5alskszpg5jfkf2n-bzip2-1.0.6.0.1-dev/include -isystem /nix/store/50xb5gyw4klzn6vwri1w30d1dv4iyjah-glibc-2.24-dev/include -isystem /nix/store/18ns8aqaglqh7k0fn2cqih8kc29qsryg-python-2.7.12/include -isystem /nix/store/nsf0gr6ns0jqm6a2928c74vz1pshrpbn-icu4c-57.1-dev/include -isystem /nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include -isystem /nix/store/gimgjh705p3jlpkccrsxaq3y0n2jbr8l-libc++abi-3.8.1/include -isystem /nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1 -O2 -D_FORTIFY_SOURCE=2 -fstack-protector-strong --param ssp-buffer-size=4 -fPIC -fno-strict-overflow -Wformat -Wformat-security -Werror=format-security
```

If I start the same thing, but with the -isystem flag at the begining, then it works!:

```
/nix/store/ivxv157mcimqkqyvqkdgmrvz2l18zqjw-clang-3.8.1/bin/clang++ -isystem /nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1 -c -x c++ -O4 -Wno-inline -Wall -pthread -fPIC -m64 -DBOOST_ALL_NO_LIB=1 -DBOOST_CHRONO_DYN_LINK=1 -DBOOST_CONTEXT_DYN_LINK=1 -DBOOST_COROUTINES_DYN_LINK=1 -DBOOST_COROUTINES_SOURCE -DBOOST_DISABLE_ASSERTS -DBOOST_SYSTEM_DYN_LINK=1 -DBOOST_SYSTEM_NO_DEPRECATED -DBOOST_THREAD_BUILD_DLL=1 -DBOOST_THREAD_POSIX -DBOOST_THREAD_USE_DLL=1 -DNDEBUG -I. libs/coroutine/src/posix/stack_traits.cpp -B/nix/store/ivxv157mcimqkqyvqkdgmrvz2l18zqjw-clang-3.8.1/lib -B/nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24/lib/ -idirafter /nix/store/50xb5gyw4klzn6vwri1w30d1dv4iyjah-glibc-2.24-dev/include -idirafter '/nix/store/ivxv157mcimqkqyvqkdgmrvz2l18zqjw-clang-3.8.1/lib/gcc/*/*/include-fixed' -B/nix/store/79rdy3pda2zz8wym9gz6pkrmj5mgv72j-clang-wrapper-3.8.1/bin/ -isystem /nix/store/x16gqmbzj7bfrkd8a7gz2ld4f0k0i5lx-expat-2.2.0-dev/include -isystem /nix/store/mc93jj2wcg0i1kdk54gkcmv80wnj790v-zlib-1.2.8-dev/include -isystem /nix/store/ckninlzl238f017r5alskszpg5jfkf2n-bzip2-1.0.6.0.1-dev/include -isystem /nix/store/50xb5gyw4klzn6vwri1w30d1dv4iyjah-glibc-2.24-dev/include -isystem /nix/store/18ns8aqaglqh7k0fn2cqih8kc29qsryg-python-2.7.12/include -isystem /nix/store/nsf0gr6ns0jqm6a2928c74vz1pshrpbn-icu4c-57.1-dev/include -isystem /nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include -isystem /nix/store/gimgjh705p3jlpkccrsxaq3y0n2jbr8l-libc++abi-3.8.1/include -isystem /nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1 -O2 -D_FORTIFY_SOURCE=2 -fstack-protector-strong --param ssp-buffer-size=4 -fPIC -fno-strict-overflow -Wformat -Wformat-security -Werror=format-security
```
