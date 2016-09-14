From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.0.1: Loading temp shared object failed
Date: Wed, 14 Sep 2016 23:51:30 +0000
Message-ID: <18558.c247191962@nixpkgs.nixlore.dev>
In-Reply-To: <18558@nixpkgs.nixlore.dev>
References: <18558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18558#issuecomment-247191962
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz I just tried https://github.com/NixOS/nixpkgs/commit/e0deed0110ce2627d19eae04c16e8341f1d81269. It gives the original error:

```
...
[33 of 64] Compiling OpenCV.Internal.Core.Types.Mat ( src/OpenCV/Internal/Core/Types/Mat.hs, dist/build/OpenCV/Internal/Core/Types/Mat.o )
ghc: panic! (the 'impossible' happened)
  (GHC version 8.0.1 for x86_64-unknown-linux):
    Loading temp shared object failed: /tmp/nix-build-opencv-0.0.0.drv-0/ghc12085_0/libghc_253.so: undefined symbol: inline_c_OpenCV_Internal_Exception_1_2402dbf3aea4f7f79392b71ed42618962a22e9aa

Please report this as a GHC bug:  http://www.haskell.org/ghc/reportabug

ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
ghc: unable to decommit memory: Invalid argument
Setup: unable to decommit memory: Invalid argument
Setup: unable to decommit memory: Invalid argument
builder for ‘/nix/store/62wd2qbmqjwvfp3lyzh8vg8ahc2kjn5j-opencv-0.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/62wd2qbmqjwvfp3lyzh8vg8ahc2kjn5j-opencv-0.0.0.drv’ failed
```
