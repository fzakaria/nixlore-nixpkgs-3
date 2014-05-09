From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin: old libstdc++ on 10.6 hydra vs new libc++ on 10.9+ machines in the toolchain wreaking havoc
Date: Fri, 09 May 2014 21:55:05 +0000
Message-ID: <2593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2593
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ppl](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/ppl/default.nix) has just failed to build for me this way:
```
/bin/bash ../../libtool  --tag=CXX   --mode=link g++  -g -O2  -W -Wall   -o ppl_lcdd ppl_lcdd.o ../../src/libppl.la ../../utils/libppl_utils.a -lgmpxx -lgmp
libtool: link: g++ -g -O2 -W -Wall -o .libs/ppl_lcdd ppl_lcdd.o -Wl,-bind_at_load  ../../src/.libs/libppl.dylib ../../utils/libppl_utils.a -lgmpxx -lgmp
Undefined symbols for architecture x86_64:
  "operator<<(std::__1::basic_ostream<char, std::__1::char_traits<char> >&, __mpq_struct const*)", referenced from:
      (anonymous namespace)::write_polyhedron(std::__1::basic_ostream<char, std::__1::char_traits<char> >&, Parma_Polyhedra_Library::C_Polyhedron const&, (anonymous namespace)::Representation) in ppl_lcdd.o
  "operator<<(std::__1::basic_ostream<char, std::__1::char_traits<char> >&, __mpz_struct const*)", referenced from:
      (anonymous namespace)::write_polyhedron(std::__1::basic_ostream<char, std::__1::char_traits<char> >&, Parma_Polyhedra_Library::C_Polyhedron const&, (anonymous namespace)::Representation) in ppl_lcdd.o
  "operator>>(std::__1::basic_istream<char, std::__1::char_traits<char> >&, __mpq_struct*)", referenced from:
      (anonymous namespace)::read_coefficients(std::__1::basic_istream<char, std::__1::char_traits<char> >&, (anonymous namespace)::Number_Type, std::__1::vector<__gmp_expr<__mpz_struct [1], __mpz_struct [1]>, std::__1::allocator<__gmp_expr<__mpz_struct [1], __mpz_struct [1]> > >&, __gmp_expr<__mpz_struct [1], __mpz_struct [1]>&) in ppl_lcdd.o
  "operator>>(std::__1::basic_istream<char, std::__1::char_traits<char> >&, __mpz_struct*)", referenced from:
      (anonymous namespace)::read_coefficients(std::__1::basic_istream<char, std::__1::char_traits<char> >&, (anonymous namespace)::Number_Type, std::__1::vector<__gmp_expr<__mpz_struct [1], __mpz_struct [1]>, std::__1::allocator<__gmp_expr<__mpz_struct [1], __mpz_struct [1]> > >&, __gmp_expr<__mpz_struct [1], __mpz_struct [1]>&) in ppl_lcdd.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[4]: *** [ppl_lcdd] Error 1
make[3]: *** [all-recursive] Error 1
make[2]: *** [all-recursive] Error 1
make[1]: *** [all-recursive] Error 1
make: *** [all] Error 2
builder for `/nix/store/icja8fji9vb752bbz6dgy2m1kg6v7m5w-ppl-1.0.drv' failed with exit code 2
@ build-failed /nix/store/icja8fji9vb752bbz6dgy2m1kg6v7m5w-ppl-1.0.drv - 1 builder for `/nix/store/icja8fji9vb752bbz6dgy2m1kg6v7m5w-ppl-1.0.drv' failed with exit code 2
cannot build derivation `/nix/store/6nky3vaz5q71sk5l1h9smkpqyf03745p-gcc-4.8.2.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/p61rya43nq8nq2wym7dw5si6dxxblsr7-gcc-wrapper-4.8.2.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/j7xpzib4fj6qhx3j9pyi9mhqrvv6z78v-stdenv.drv': 1 dependencies couldn't be built
```
I've checked `gmpxx` and found this:
```
% nm /nix/store/x52mfsvjaz1k82iy8hh5bmh1jhz62kwg-gmp-5.1.3/lib/libgmpxx.dylib | c++filt | grep 'operator<<'
0000000000002050 T operator<<(std::ostream&, __mpf_struct const*)
00000000000021e0 T operator<<(std::ostream&, __mpq_struct const*)
0000000000002240 T operator<<(std::ostream&, __mpz_struct const*)
```
There is a mismatch that looks like a difference between versions of `libstdc++` used to build `ppl` and `gmpxx` (where the latter was initially fetched from a hydra binary cache, that was being built by a OS X 10.6 machine aka darwin10.2.0 and i'm running 10.9 aka darwin13.1.0): `std::ostream&` vs `std::__1::basic_ostream<char, std::__1::char_traits<char> >&`

This feels like chicken-and-egg problem: I seem to have problems with my toolchain, but to fix them, I have to rebuild the new toolchain with the old broken one. (Notice that `ppl` was being built in response to stdenv/gcc update.)

I've currently managed to avoid this build failure by disabling the parts of ppl that need `operator<<` as they happened to be in a non-critical part of that package. Apparently, I was lucky.

How do I properly bootstrap the toolchain? I think there was a bug that should've forced gmp to be rebuilt properly _before_ ppl/gcc?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2593
