From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gfortran on stdenv-updates broken by strange link-time error
Date: Thu, 03 Oct 2013 15:33:11 +0000
Message-ID: <1038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1038
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gfortran won't build anymore in the stdenv-updates branch. We have two errors:

 1) Some compile-time error about a missing include file "bconfig.h". This error seems to be harmless, i.e. it's probably a race condition caused by an underspeficied dependency in the build system. Simply re-running the build fixes this issue. We could probably disable parallelBuilding to get rid of this for good.

 2) The error visible in http://hydra.nixos.org/build/6187166/nixlog/1/raw is for real though. gfortran won't link:
```
/tmp/nix-build-gfortran-4.8.1.drv-0/build/prev-x86_64-unknown-linux-gnu/libstdc++-v3/src/.libs/libstdc++.a(istream.o): In function `std::istream::ignore(long, int)':
istream.cc:(.text._ZNSi6ignoreEli+0x211): undefined reference to `std::istream::ignore(long)'
/tmp/nix-build-gfortran-4.8.1.drv-0/build/prev-x86_64-unknown-linux-gnu/libstdc++-v3/src/.libs/libstdc++.a(istream.o): In function `std::basic_istream<wchar_t, std::char_traits<wchar_t> >::ignore(long, unsigned int)':
istream.cc:(.text._ZNSt13basic_istreamIwSt11char_traitsIwEE6ignoreElj+0x221): undefined reference to `std::basic_istream<wchar_t, std::char_traits<wchar_t> >::ignore(long)'
collect2: error: ld returned 1 exit status
```
Does anyone have any idea how to remedy this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1038
