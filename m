From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ledger: doesn't build
Date: Fri, 01 Sep 2017 03:04:53 +0000
Message-ID: <28812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28812
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pkgs.ledger doesn't build

### Steps to reproduce
```
$ nixos-version
nixos-version: 18.03.git.39a982d (Impala)

$ git rev-parse HEAD
39a982dc3ecc398f01c9ab382e842873b58e9f4b

$ nix-build . -A pkgs.ledger
these derivations will be built:
  /nix/store/mj26l5zg3p2mzskk0aimfbs9bcbk477k-ledger-3.1.1.drv
building path(s) ‘/nix/store/vdk47j5zbqz1jy4mn172cy3479q4f132-ledger-3.1.1’
unpacking sources
unpacking source archive /nix/store/l1ylmldbnijim4f49h04dk13ymxrlyci-ledger
source root is ledger
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/vdk47j5zbqz1jy4mn172cy3479q4f132-ledger-3.1.1/include -DCMAKE_INSTALL_LIBDIR=/nix/store/vdk47j5zbqz1jy4mn172cy3479q4f132-ledger-3.1.1/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/vdk47j5zbqz1jy4mn172cy3479q4f132-ledger-3.1.1/lib -DCMAKE_INSTALL_PREFIX=/nix/store/vdk47j5zbqz1jy4mn172cy3479q4f132-ledger-3.1.1 -DCMAKE_INSTALL_LIBDIR=lib 
-- The C compiler identification is GNU 6.4.0
-- The CXX compiler identification is GNU 6.4.0
-- Check for working C compiler: /nix/store/5sx2pmb2w3dyzpay0ib837hjiv0w7kqs-gcc-wrapper-6.4.0/bin/gcc
-- Check for working C compiler: /nix/store/5sx2pmb2w3dyzpay0ib837hjiv0w7kqs-gcc-wrapper-6.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/5sx2pmb2w3dyzpay0ib837hjiv0w7kqs-gcc-wrapper-6.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/5sx2pmb2w3dyzpay0ib837hjiv0w7kqs-gcc-wrapper-6.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PythonInterp: /nix/store/2nsq3cpqy514n5raqdzpfh6lprpqlmjk-python-2.7.13/bin/python2.7 (found version "2.7.13") 
-- Boost version: 1.62.0
-- Found the following Boost libraries:
--   date_time
--   filesystem
--   system
--   iostreams
--   regex
--   unit_test_framework
-- Looking for access
-- Looking for access - found
-- Looking for realpath
-- Looking for realpath - found
-- Looking for getpwuid
-- Looking for getpwuid - found
-- Looking for getpwnam
-- Looking for getpwnam - found
-- Looking for ioctl
-- Looking for ioctl - found
-- Looking for isatty
-- Looking for isatty - found
-- Performing Test UNIX_PIPES_COMPILES
-- Performing Test UNIX_PIPES_COMPILES - Success
-- Performing Test BOOST_REGEX_UNICODE_RUNS
-- Performing Test BOOST_REGEX_UNICODE_RUNS - Failed
-- Looking for readline in edit
-- Looking for readline in edit - found
-- Performing Test HAVE_WORKING_UTFCPP
-- Performing Test HAVE_WORKING_UTFCPP - Success
-- Configuring done
-- Generating done
-- Build files have been written to: /tmp/nix-build-ledger-3.1.1.drv-0/ledger/build
building
build flags: -j1 -l1 SHELL=/nix/store/nm9h53kd0ngh28wm42rivh2lc2d69nzl-bash-4.4-p12/bin/bash
Scanning dependencies of target libledger
[  1%] Building CXX object src/CMakeFiles/libledger.dir/stats.cc.o
In file included from include/boost/utility/enable_if.hpp:15:0,
                 from include/boost/range/has_range_iterator.hpp:21,
                 from include/boost/range/difference_type.hpp:21,
                 from include/boost/range/size_type.hpp:19,
                 from include/boost/range/size.hpp:21,
                 from include/boost/range/functions.hpp:20,
                 from include/boost/range/iterator_range_core.hpp:38,
                 from include/boost/range/iterator_range.hpp:13,
                 from include/boost/range/as_literal.hpp:22,
                 from include/boost/algorithm/string/trim.hpp:19,
                 from include/boost/algorithm/string.hpp:19,
                 from /tmp/nix-build-ledger-3.1.1.drv-0/ledger/build/system.hh:174,
                 from /tmp/nix-build-ledger-3.1.1.drv-0/ledger/src/stats.cc:32:
include/boost/core/enable_if.hpp: In instantiation of 'struct boost::enable_if<boost::optional_detail::is_optional_val_init_candidate<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> >, const boost::optional<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> > >&>, void>':
include/boost/optional/optional.hpp:696:12:   required by substitution of 'template<class Expr> boost::optional<T>::optional(Expr&&, typename boost::enable_if<boost::optional_detail::is_optional_val_init_candidate<T, Expr> >::type*) [with Expr = const boost::optional<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> > >&]'
include/boost/type_traits/is_constructible.hpp:33:65:   required by substitution of 'template<class T, class Arg, class> static boost::type_traits::yes_type boost::detail::is_constructible_imp::test1(int) [with T = std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> >; Arg = const boost::optional<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> > >&; <template-parameter-1-3> = <missing>]'
include/boost/type_traits/is_constructible.hpp:47:178:   required from 'struct boost::is_constructible<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> >, const boost::optional<std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >)>, std::allocator<std::pair<const std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<boost::optional<ledger::value_t>, bool> > > > >&>'
include/boost/optional/optional.hpp:589:22:   required from 'struct boost::optional_detail::is_convertible_to_T_or_factory<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> >, const boost::optional<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> > >&>'
include/boost/optional/optional.hpp:605:56:   required from 'struct boost::optional_detail::is_optional_val_init_candidate<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> >, const boost::optional<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> > >&>'
include/boost/core/enable_if.hpp:41:10:   required from 'struct boost::enable_if<boost::optional_detail::is_optional_val_init_candidate<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> >, const boost::optional<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> > >&>, boost::optional<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> > >&>'
include/boost/optional/optional.hpp:735:5:   required by substitution of 'template<class Expr> typename boost::enable_if<boost::optional_detail::is_optional_val_init_candidate<T, Expr>, boost::optional<T>&>::type boost::optional<T>::operator=(Expr&&) [with Expr = const boost::optional<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> > >&]'
/tmp/nix-build-ledger-3.1.1.drv-0/ledger/src/item.h:127:22:   required from here
include/boost/core/enable_if.hpp:41:10: error: incomplete type 'boost::optional_detail::is_optional_val_init_candidate<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> >, const boost::optional<std::map<std::__cxx11::basic_string<char>, std::pair<boost::optional<ledger::value_t>, bool>, boost::function<bool(std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char>)> > >&>' used in nested name specifier
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:63: src/CMakeFiles/libledger.dir/stats.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:125: src/CMakeFiles/libledger.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for ‘/nix/store/mj26l5zg3p2mzskk0aimfbs9bcbk477k-ledger-3.1.1.drv’ failed with exit code 2
error: build of ‘/nix/store/mj26l5zg3p2mzskk0aimfbs9bcbk477k-ledger-3.1.1.drv’ failed
```
@jwiegley @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28812
