From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Scylladb: fix build under sandboxing
Date: Mon, 07 Oct 2019 15:08:53 +0000
Message-ID: <70576.c539058397@nixpkgs.nixlore.dev>
In-Reply-To: <70576@nixpkgs.nixlore.dev>
References: <70576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70576#issuecomment-539058397
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had trouble building this:

  Build Failure
```
builder for '/nix/store/k2npwcd30nrcbgyy8xl67mqrn1pjwh2i-scylladb-3.0.5.drv' failed with exit code 1; last 10 log lines:
  g++ -MD -MT build/release/database.o -MF build/release/database.o.d -std=gnu++1z -g  -Wall -Werror -Wno-error=deprecated-declarations -fvisibility=hidden  -pthread -I/build/scylla-403f66e/seastar -U_FORTIFY_SOURCE  -gz -march=westmere -fconcepts -I/build/scylla-403f66e/seastar/fmt -DBOOST_TEST_DYN_LINK -Wno-ignored-attributes -Wno-overloaded-virtual -Wno-maybe-uninitialized -Wno-error=cpp -Wno-stringop-overflow -DSEASTAR_HAVE_GCC6_CONCEPTS -DSEASTAR_HAS_MEMBARRIER -DSEASTAR_HAVE_LZ4_COMPRESS_DEFAULT -DSEASTAR_HAVE_ASAN_FIBER_SUPPORT -O2 -O3 --param inline-unit-growth=300 -I/build/scylla-403f66e/seastar/build/release/gen -I/build/scylla-403f66e/seastar/build/release/c-ares -I/nix/store/zf9b2449vdif958ka250i5h0qh5kkzan-jsoncpp-1.9.1/include -DBOOST_TEST_DYN_LINK -I/nix/store/76a70m24s0rkz3id21pipqz9g669qwq4-systemd-243-dev/include -Wno-maybe-uninitialized -Wno-tautological-compare -Wno-missing-braces -Wno-misleading-indentation -Wno-overflow -Wno-noexcept-type -Wno-nonnull-compare -Wno-error=deprecated-declarations -DHAVE_LIBSYSTEMD=1 -O3 --param inline-unit-growth=300 -DXXH_PRIVATE_API -I. -I build/release/gen -I seastar -I seastar/build/release/gen  -c -o build/release/database.o database.cc
  g++: fatal error: Killed signal terminated program cc1plus
  compilation terminated.
  [60/577] CXX build/release/cql3/statements/create_table_statement.o
  FAILED: build/release/cql3/statements/create_table_statement.o
  g++ -MD -MT build/release/cql3/statements/create_table_statement.o -MF build/release/cql3/statements/create_table_statement.o.d -std=gnu++1z -g  -Wall -Werror -Wno-error=deprecated-declarations -fvisibility=hidden  -pthread -I/build/scylla-403f66e/seastar -U_FORTIFY_SOURCE  -gz -march=westmere -fconcepts -I/build/scylla-403f66e/seastar/fmt -DBOOST_TEST_DYN_LINK -Wno-ignored-attributes -Wno-overloaded-virtual -Wno-maybe-uninitialized -Wno-error=cpp -Wno-stringop-overflow -DSEASTAR_HAVE_GCC6_CONCEPTS -DSEASTAR_HAS_MEMBARRIER -DSEASTAR_HAVE_LZ4_COMPRESS_DEFAULT -DSEASTAR_HAVE_ASAN_FIBER_SUPPORT -O2 -O3 --param inline-unit-growth=300 -I/build/scylla-403f66e/seastar/build/release/gen -I/build/scylla-403f66e/seastar/build/release/c-ares -I/nix/store/zf9b2449vdif958ka250i5h0qh5kkzan-jsoncpp-1.9.1/include -DBOOST_TEST_DYN_LINK -I/nix/store/76a70m24s0rkz3id21pipqz9g669qwq4-systemd-243-dev/include -Wno-maybe-uninitialized -Wno-tautological-compare -Wno-missing-braces -Wno-misleading-indentation -Wno-overflow -Wno-noexcept-type -Wno-nonnull-compare -Wno-error=deprecated-declarations -DHAVE_LIBSYSTEMD=1 -O3 --param inline-unit-growth=300 -DXXH_PRIVATE_API -I. -I build/release/gen -I seastar -I seastar/build/release/gen  -c -o build/release/cql3/statements/create_table_statement.o cql3/statements/create_table_statement.cc
  g++: fatal error: Killed signal terminated program cc1plus
  compilation terminated.
  [77/577] CXX build/release/main.o_test_env.oions.o
  ninja: build stopped: subcommand failed.
cannot build derivation '/nix/store/ga97vinhphb6gl5dqlbsxh6f0xmsbpl4-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/ga97vinhphb6gl5dqlbsxh6f0xmsbpl4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70576
1 package failed to build:
scylladb

No packages were successfully build, skip nix-shell
````
