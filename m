From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Wed, 19 Dec 2018 20:34:31 +0000
Message-ID: <52439.c448734732@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-448734732
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 instead of overriding `openblas` globally you could override it only for `opencv3` as in:

```
$ nix-build -E \
  "let pkgs = import ./. {}; \
   in pkgs.haskellPackages.opencv.override { \
        opencv3 = pkgs.opencv3.override { \
          openblas = myOpenblas; \ 
        }; \
      }"
```
