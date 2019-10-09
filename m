From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Scylladb: fix build under sandboxing
Date: Wed, 09 Oct 2019 01:45:59 +0000
Message-ID: <70576.c539782482@nixpkgs.nixlore.dev>
In-Reply-To: <70576@nixpkgs.nixlore.dev>
References: <70576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70576#issuecomment-539782482
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had trouble building this:
> 
>  Build Failure

@jonringer Thanks for triggering the build! This is a really heavy one, and it looks like grahamcofborg ran out of RAM. Scrolling up a bit in the logs: 

```
virtual memory exhausted: Cannot allocate memory
[77/577] CXX build/release/tests/cql_test_env.o
FAILED: build/release/tests/cql_test_env.o
g++ -MD -MT build/release/tests/cql_test_env.o -MF build/release/tests/cql_test_env.o.d -std=gnu++1z -g  -Wall -Werror -Wno-error=deprecated-declarations -fvisibility=hidden  -pthread -I/build/scylla-403f66e/seastar -U_FORTIFY_SOURCE  -gz -march=westmere -fconcepts -I/build/scylla-403f66e/seastar/fmt -DBOOST_TEST_DYN_LINK -Wno-ignored-attributes -Wno-overloaded-virtual -Wno-maybe-uninitialized -Wno-error=cpp -Wno-stringop-overflow -DSEASTAR_HAVE_GCC6_CONCEPTS -DSEASTAR_HAS_MEMBARRIER -DSEASTAR_HAVE_LZ4_COMPRESS_DEFAULT -DSEASTAR_HAVE_ASAN_FIBER_SUPPORT -O2 -O3 --param inline-unit-growth=300 -I/build/scylla-403f66e/seastar/build/release/gen -I/build/scylla-403f66e/seastar/build/release/c-ares -I/nix/store/zf9b2449vdif958ka250i5h0qh5kkzan-jsoncpp-1.9.1/include -DBOOST_TEST_DYN_LINK -I/nix/store/76a70m24s0rkz3id21pipqz9g669qwq4-systemd-243-dev/include -Wno-maybe-uninitialized -Wno-tautological-compare -Wno-missing-braces -Wno-misleading-indentation -Wno-overflow -Wno-noexcept-type -Wno-nonnull-compare -Wno-error=deprecated-declarations -DHAVE_LIBSYSTEMD=1 -O3 --param inline-unit-growth=300 -DXXH_PRIVATE_API -I. -I build/release/gen -I seastar -I seastar/build/release/gen  -c -o build/release/tests/cql_test_env.o tests/cql_test_env.cc
virtual memory exhausted: Cannot allocate memory
[78/577] CXX build/release/database.o
```

How do we resolve that?

I could patch it to run on `$NIX_BUILD_CORES / 2`, which I've found to be much better behaved in many instances (likely due to hyperthreading), but not sure that should be in the scope of this PR.
