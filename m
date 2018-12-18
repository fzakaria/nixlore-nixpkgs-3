From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Tue, 18 Dec 2018 20:35:45 +0000
Message-ID: <52439.c448361074@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-448361074
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsurprisingly disabling `openblas` in `opencv3` gets rids of the segfault. It does fail on the `libgomp` error that @nh2 reported earlier:

```
$ cd haskell-opencv
$ nix-build -E \
  "let pkgs = import ./. {}; \
   in pkgs.haskellPackages.opencv.override { \
     opencv3 = pkgs.opencv3.override { \
       enableOpenblas = false; \
     }; \
   }"
...
    Feature Detection
      houghLinesP:
libgomp: Out of memory allocating 927712937064 bytes
```
