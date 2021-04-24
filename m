From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Sat, 24 Apr 2021 08:56:36 +0000
Message-ID: <17162.c826060686@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-826060686
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@3noch  I see there're basically two problems now:
*  several instances of this:
```
In file included from /nix/store/hnpwygsgcwxq15za8kgc3qvnh9rpwzp0-glibc-2.32-39-dev/include/signal.h:25:
/nix/store/hnpwygsgcwxq15za8kgc3qvnh9rpwzp0-glibc-2.32-39-dev/include/features.h:397:4: error: _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror,-W#warnings]
#  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
```
I guess, it should be easy to fix, e.g. we just just need to suppress the effect of `-Werror` somehow

* a bunch of errors related to duplicate std c++ library symbols during linking, like following:
```
ld.lld: error: duplicate symbol: std::logic_error::logic_error(char const*)
>>> defined at cow-stdexcept.o:(std::logic_error::logic_error(char const*)) in archive /nix/store/sjfbbay5xhifzpipm4k007svlrpjbx2p-gcc-10.2.0/lib64/gcc/x86_64-unknown-linux-gnu/10.2.0/../../../../lib64/libstdc++.a
>>> defined at stdexcept.cpp
>>>            stdexcept.cpp.o:(.text._ZNSt11logic_errorC2EPKc+0x0) in archive ThirdParty/Linux/LibCxx/lib/Linux/x86_64-unknown-linux-gnu/libc++.a
```
Here we see symbols from system `libstd++` clashing with ones from `Engine/Source/ThirdParty/Linux/LibCxx`. I wonder why they supply their-own version, given it's a pretty standard stuff.
