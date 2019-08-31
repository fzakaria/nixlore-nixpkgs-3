From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sat, 31 Aug 2019 09:35:08 +0000
Message-ID: <65041.c526816454@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-526816454
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't we need to handle the following issue?
https://discuss.pytorch.org/t/issues-linking-with-libtorch-c-11-abi/29510

I am now making this nix-shell environment (https://github.com/wavewave/hasktorch/blob/8c01de9143405f59ae77090bf31d44376b8ed483/shell.nix) to compile hasktorch, and `cabal new-build libtorch-ffi` worked, but `cabal new-build hasktorch` ended up with this error:
```
[nix-shell:~/repo/srcc/hasktorch]$ cabal new-build hasktorch
Build profile: -w ghc-8.6.5 -O1
In order, the following will be built (use -v for more details):
 - hasktorch-0.2.0.0 (lib) (first run)
Preprocessing library for hasktorch-0.2.0.0..
Building library for hasktorch-0.2.0.0..
<command line>: can't load .so/.DLL for: /home/wavewave/repo/srcc/hasktorch/dist-newstyle/build/x86_64-linux/ghc-8.6.5/libtorch-ffi-1.1.0.0/build/libHSlibtorch-ffi-1.1.0.0-inplace-ghc8.6.5.so (/home/wavewave/repo/srcc/hasktorch/dist-newstyle/build/x86_64-linux/ghc-8.6.5/libtorch-ffi-1.1.0.0/build/libHSlibtorch-ffi-1.1.0.0-inplace-ghc8.6.5.so: undefined symbol: _ZN3c105ErrorC2ENS_14SourceLocationERKSs)

$ [nix-shell:~/repo/srcc/hasktorch]$ c++filt _ZN3c105ErrorC2ENS_14SourceLocationERKSs
c10::Error::Error(c10::SourceLocation, std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
```which seems to be related to C++11 ABI.
