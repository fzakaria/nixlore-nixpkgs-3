From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gengetopt is broken
Date: Mon, 14 Aug 2017 08:37:35 +0000
Message-ID: <28255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28255
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gengetopt doesn't build anymore https://hydra.nixos.org/build/55897696
As a consequence it's impossible to build OpenWRT on NixOS.
```
make[4]: Entering directory '/build/gengetopt-2.22.6/src'
/nix/store/4yvcxwldmcyszgnf3v10v1zkw186vcal-bash-4.4-p12/bin/bash ../libtool --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..  -I../gl -I../gl   -g -O2 -c -o parser.lo parser.cc
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -I../gl -I../gl -g -O2 -c parser.cc  -fPIC -DPIC -o .libs/parser.o
In file included from /nix/store/ac52m7xpqggnf368sc9friqwgcjczwis-gcc-5.4.0/include/c++/5.4.0/bits/stl_algobase.h:61:0,
                 from /nix/store/ac52m7xpqggnf368sc9friqwgcjczwis-gcc-5.4.0/include/c++/5.4.0/bits/char_traits.h:39,
                 from /nix/store/ac52m7xpqggnf368sc9friqwgcjczwis-gcc-5.4.0/include/c++/5.4.0/string:40,
                 from ./parser.yy:31:
/nix/store/ac52m7xpqggnf368sc9friqwgcjczwis-gcc-5.4.0/include/c++/5.4.0/bits/cpp_type_traits.h:214:12: error: redefinition of 'struct std::__is_integer<int>'
     struct __is_integer<int>
            ^
/nix/store/ac52m7xpqggnf368sc9friqwgcjczwis-gcc-5.4.0/include/c++/5.4.0/bits/cpp_type_traits.h:176:12: error: previous definition of 'struct std::__is_integer<int>'
     struct __is_integer<wchar_t>
            ^
make[4]: *** [Makefile:751: parser.lo] Error 1
make[4]: Leaving directory '/build/gengetopt-2.22.6/src'
make[3]: *** [Makefile:808: all-recursive] Error 1
make[3]: Leaving directory '/build/gengetopt-2.22.6/src'
make[2]: *** [Makefile:597: all] Error 2
make[2]: Leaving directory '/build/gengetopt-2.22.6/src'
make[1]: *** [Makefile:609: all-recursive] Error 1
make[1]: Leaving directory '/build/gengetopt-2.22.6'
make: *** [Makefile:519: all] Error 2
```
### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28255
