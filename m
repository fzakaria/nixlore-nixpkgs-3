From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation of clang (or llvmPackages*.tools) fails to evaluate
Date: Tue, 30 Oct 2018 22:00:18 +0000
Message-ID: <49475.c434485792@nixpkgs.nixlore.dev>
In-Reply-To: <49475@nixpkgs.nixlore.dev>
References: <49475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49475#issuecomment-434485792
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `pkgs.targetPackages` != `pkgs` in cross builds. This because at then end of `/pkgs/stdenv/booter.nix` it makes a fake stadenv so things like `targetPackages.stdenv.cc` go to a good choice of C compiler to use at run time (a choice that would technically be made by the next change).

In this case, well, there is no next stage so hard to tell what runtime libraries to use! It's unfortunate. Not sure what the best fix is.
```
nix build -f channel:nixos-unstable pkgsCross.musl64.llvmPackages.clang-unwrapped
```
is fine since it has no runtime libs and indeed evals fine.
