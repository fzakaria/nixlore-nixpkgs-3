From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix fails to cross compile after nlohmann_json bump
Date: Sat, 30 Nov 2019 20:27:05 +0000
Message-ID: <74748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74748
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On current Nixpkgs `master` (`f97746ba2726128dcf40134837ffd13b4042e95d`), Nix fails to cross compile on `aarch64-multiplatform`:

**To Reproduce**
```
$ nix build nixpkgs.pkgsCross.aarch64-multiplatform.nix
...
  CXX    src/libutil/util.o
  CXX    src/libstore/builtins/buildenv.o
In file included from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/cassert:44,
                 from src/libutil/json.hh:5,
                 from src/libstore/build.cc:12:
src/libutil/json.hh: In destructor 'nix::JSONPlaceholder::~JSONPlaceholder()':
src/libutil/json.hh:173:31: warning: 'bool std::uncaught_exception()' is deprecated [-Wdeprecated-declarations]
         assert(!first || std::uncaught_exception());
                               ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/new:40,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/ext/new_allocator.h:33,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/aarch64-unknown-linux-gnu/bits/c++allocator.h:33,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/bits/allocator.h:46,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/memory:63,
                 from src/libutil/ref.hh:3,
                 from src/libutil/types.hh:4,
                 from src/libstore/references.hh:3,
                 from src/libstore/build.cc:1:
/nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/exception:102:8: note: declared here
   bool uncaught_exception() _GLIBCXX_USE_NOEXCEPT __attribute__ ((__pure__));
        ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/cassert:44,
                 from src/libutil/json.hh:5,
                 from src/libstore/build.cc:12:
src/libutil/json.hh:173:50: warning: 'bool std::uncaught_exception()' is deprecated [-Wdeprecated-declarations]
         assert(!first || std::uncaught_exception());
                                                  ^
In file included from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/new:40,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/ext/new_allocator.h:33,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/aarch64-unknown-linux-gnu/bits/c++allocator.h:33,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/bits/allocator.h:46,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/memory:63,
                 from src/libutil/ref.hh:3,
                 from src/libutil/types.hh:4,
                 from src/libstore/references.hh:3,
                 from src/libstore/build.cc:1:
/nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/exception:102:8: note: declared here
   bool uncaught_exception() _GLIBCXX_USE_NOEXCEPT __attribute__ ((__pure__));
        ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/cassert:44,
                 from src/libutil/json.hh:5,
                 from src/libstore/build.cc:12:
src/libutil/json.hh:173:50: warning: 'bool std::uncaught_exception()' is deprecated [-Wdeprecated-declarations]
         assert(!first || std::uncaught_exception());
                                                  ^
In file included from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/new:40,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/ext/new_allocator.h:33,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/aarch64-unknown-linux-gnu/bits/c++allocator.h:33,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/bits/allocator.h:46,
                 from /nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/memory:63,
                 from src/libutil/ref.hh:3,
                 from src/libutil/types.hh:4,
                 from src/libstore/references.hh:3,
                 from src/libstore/build.cc:1:
/nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/exception:102:8: note: declared here
   bool uncaught_exception() _GLIBCXX_USE_NOEXCEPT __attribute__ ((__pure__));
        ^~~~~~~~~~~~~~~~~~
src/libutil/util.cc: In function 'void nix::_interrupted()':
src/libutil/util.cc:1182:35: warning: 'bool std::uncaught_exception()' is deprecated [-Wdeprecated-declarations]
     if (!interruptThrown && !std::uncaught_exception()) {
                                   ^~~~~~~~~~~~~~~~~~
In file included from src/libutil/lazy.hh:1,
                 from src/libutil/util.cc:1:
/nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/exception:102:8: note: declared here
   bool uncaught_exception() _GLIBCXX_USE_NOEXCEPT __attribute__ ((__pure__));
        ^~~~~~~~~~~~~~~~~~
src/libutil/util.cc:1182:54: warning: 'bool std::uncaught_exception()' is deprecated [-Wdeprecated-declarations]
     if (!interruptThrown && !std::uncaught_exception()) {
                                                      ^
In file included from src/libutil/lazy.hh:1,
                 from src/libutil/util.cc:1:
/nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/exception:102:8: note: declared here
   bool uncaught_exception() _GLIBCXX_USE_NOEXCEPT __attribute__ ((__pure__));
        ^~~~~~~~~~~~~~~~~~
src/libutil/util.cc:1182:54: warning: 'bool std::uncaught_exception()' is deprecated [-Wdeprecated-declarations]
     if (!interruptThrown && !std::uncaught_exception()) {
                                                      ^
In file included from src/libutil/lazy.hh:1,
                 from src/libutil/util.cc:1:
/nix/store/7k8iqxb1vapjqspj2fx75m7hrr7spdz2-aarch64-unknown-linux-gnu-stage-final-gcc-debug-8.3.0/aarch64-unknown-linux-gnu/include/c++/8.3.0/exception:102:8: note: declared here
   bool uncaught_exception() _GLIBCXX_USE_NOEXCEPT __attribute__ ((__pure__));
        ^~~~~~~~~~~~~~~~~~
  CXX    src/libstore/derivations.o
  CXX    src/libstore/crypto.o
  CXX    src/libstore/builtins/fetchurl.o
  CXX    src/libstore/download.o
  CXX    src/libstore/export-import.o
  CXX    src/libstore/gc.o
during IPA pass: cp
src/libstore/download.cc: In member function 'size_t nix::CurlDownloader::DownloadItem::headerCallback(void*, size_t, size_t)':
src/libstore/download.cc:937:1: internal compiler error: Segmentation fault
 }
 ^
0xb6fd1f crash_signal
        ../../gcc-8.3.0/gcc/toplev.c:325
0x9ca654 gsi_prev
        ../../gcc-8.3.0/gcc/gimple-iterator.h:201
0x9ca654 determine_locally_known_aggregate_parts
        ../../gcc-8.3.0/gcc/ipa-prop.c:1624Add any other context about the problem here.
0x9ce9d3 ipa_compute_jump_functions_for_edge
        ../../gcc-8.3.0/gcc/ipa-prop.c:1996
0x9cf82a ipa_compute_jump_functions_for_bb
        ../../gcc-8.3.0/gcc/ipa-prop.c:2024
0x9cf82a analysis_dom_walker::before_dom_children(basic_block_def*)
        ../../gcc-8.3.0/gcc/ipa-prop.c:2542
0x10fc0c7 dom_walker::walk(basic_block_def*)
        ../../gcc-8.3.0/gcc/domwalk.c:353
0x9d220b ipa_analyze_node(cgraph_node*)
        ../../gcc-8.3.0/gcc/ipa-prop.c:2612
0x116a65f ipcp_generate_summary
        ../../gcc-8.3.0/gcc/ipa-cp.c:5135
0xaaf534 execute_ipa_summary_passes(ipa_opt_pass_d*)
        ../../gcc-8.3.0/gcc/passes.c:2200
0x7fbbf0 ipa_passes
        ../../gcc-8.3.0/gcc/cgraphunit.c:2448
0x7fbbf0 symbol_table::compile()
        ../../gcc-8.3.0/gcc/cgraphunit.c:2558
0x7fd3d9 symbol_table::compile()
        ../../gcc-8.3.0/gcc/cgraphunit.c:2537
0x7fd3d9 symbol_table::finalize_compilation_unit()
        ../../gcc-8.3.0/gcc/cgraphunit.c:2717
Please submit a full bug report,
with preprocessed source if appropriate.
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
make: *** [mk/patterns.mk:3: src/libstore/download.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/4z3qv3s1bj56z9nxazs5ml3vmf8dl49r-nix-2.3.1-aarch64-unknown-linux-gnu.drv' failed with exit code 2
```
**Expected behavior**
Nix should cross compile as it used to.

**Additional context**

`git bisect` tells me, that https://github.com/NixOS/nixpkgs/commit/1dd63ad320d943e173308258a399f31ded0d4de4 introduced the breakage, `nlohmann_json` is a direct dependency of Nix.

I thought about opening the issue in the Nix repo, but as I didn't test for latest Nix master, I thought it would make sense to start discussion here at Nixpkgs.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgsCross.aarch64-multiplatform.nix nix
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74748
