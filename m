From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib2geom: init at 1.0
Date: Thu, 16 Apr 2020 06:41:22 +0000
Message-ID: <50286.c614446269@nixpkgs.nixlore.dev>
In-Reply-To: <50286@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286#issuecomment-614446269
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, there's a darwin problem
```
[11/95] Building CXX object tests/CMakeFiles/rotated-rect-test.dir/rotated-rect-test.cpp.o
FAILED: tests/CMakeFiles/rotated-rect-test.dir/rotated-rect-test.cpp.o
/nix/store/1ngwf6wvh9hf1vz3h2h5znqi90fa86q1-clang-wrapper-7.1.0/bin/clang++   -I/nix/store/m3j6p2gzazmh3fx39kz1l01xmifaqbqn-glib-2.64.1-dev/include/glib-2.0 -I/nix/store/vhp0hj6r62cj7y1wbwy885xxr1f2m42a-glib-2.64.1/lib/glib-2.0/include -I../include -I../include/2geom -arch x86_64   -std=c++11 -MD -MT tests/CMakeFiles/rotated-rect-test.dir/rotated-rect-test.cpp.o -MF tests/CMakeFiles/rotated-rect-test.dir/rotated-rect-test.cpp.o.d -o tests/CMakeFiles/rotated-rect-test.dir/rotated-rect-test.cpp.o -c ../tests/rotated-rect-test.cpp
In file included from ../tests/rotated-rect-test.cpp:35:
../include/2geom/rotated-rect.h:79:32: error: implicit instantiation of undefined template 'std::__1::array<Geom::Point, 4>'
    const std::array<Point, 4> m_corners;
                               ^
/nix/store/47m4h1bb5df8k6031qbljfr4w3m63f68-libc++-7.1.0/include/c++/v1/__tuple:223:64: note: template is declared here
template <class _Tp, size_t _Size> struct _LIBCPP_TEMPLATE_VIS array;
                                                               ^
../tests/rotated-rect-test.cpp:117:1: warning: 'InstantiateTestCase_P_IsDeprecated' is deprecated: INSTANTIATE_TEST_CASE_P is deprecated, please use INSTANTIATE_TEST_SUITE_P [-Wdeprecated-declarations]
INSTANTIATE_TEST_CASE_P(intesect_non_aligned, RotatedRectTest, testing::Values(
^
/nix/store/hjysj1qari3harv79iv4qn777hwvx54n-gtest-1.10.0-dev/include/gtest/gtest-param-test.h:496:38: note: expanded from macro 'INSTANTIATE_TEST_CASE_P'
  static_assert(::testing::internal::InstantiateTestCase_P_IsDeprecated(), \
                                     ^
/nix/store/hjysj1qari3harv79iv4qn777hwvx54n-gtest-1.10.0-dev/include/gtest/internal/gtest-internal.h:1207:1: note: 'InstantiateTestCase_P_IsDeprecated' has been explicitly marked deprecated here
GTEST_INTERNAL_DEPRECATED(
^
/nix/store/hjysj1qari3harv79iv4qn777hwvx54n-gtest-1.10.0-dev/include/gtest/internal/gtest-port.h:2224:59: note: expanded from macro 'GTEST_INTERNAL_DEPRECATED'
#define GTEST_INTERNAL_DEPRECATED(message) __attribute__((deprecated(message)))
                                                          ^
1 warning and 1 error generated.
```
