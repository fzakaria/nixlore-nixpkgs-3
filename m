From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC-8.0.1: Loading temp shared object failed
Date: Tue, 13 Sep 2016 11:52:08 +0000
Message-ID: <18558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18558
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building our [haskell-opencv](https://github.com/LumiGuide/haskell-opencv.git) library with GHC-8.0.1 used to succeed. 
However, after switching to `nixos-16.09` the build started failing:

```
git clone https://github.com/LumiGuide/haskell-opencv.git
cd haskell-opencv
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-16.09.tar.gz
...
[33 of 64] Compiling OpenCV.Internal.Core.Types.Mat ( src/OpenCV/Internal/Core/Types/Mat.hs, dist/build/OpenCV/Internal/Core/Types/Mat.o )
ghc: panic! (the 'impossible' happened)
  (GHC version 8.0.1 for x86_64-unknown-linux):
    Loading temp shared object failed: /tmp/nix-build-opencv-0.0.0.drv-0/ghc8717_0/libghc_253.so: undefined symbol: inline_c_OpenCV_Internal_Exception_1_2402dbf3aea4f7f79392b71ed42618962a22e9aa

Please report this as a GHC bug:  http://www.haskell.org/ghc/reportabug
```

The same error occurs with nixpkgs master c542e6d239f6e9e3ca8862bf35a804de90740d1a.

I know the build succeeds with nixpkgs 55120ac4cb6ee9c051006508390c48649301e6db. So it's caused by some commit in the [55120ac...master](https://github.com/NixOS/nixpkgs/compare/55120ac4cb6ee9c051006508390c48649301e6db...master) range.

(This might be related to: https://ghc.haskell.org/trac/ghc/ticket/12152 or https://ghc.haskell.org/trac/ghc/ticket/11499).

@peti any idea what's going on?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18558
