From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build profiling libraries in 'haskellPackages' by default?
Date: Wed, 01 Feb 2017 10:38:05 +0000
Message-ID: <22340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22340
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Serious Haskell hackers need to profile their code, and that requires special variants of the libraries involved in the build. By default, we don't build those libraries. Should we? If we do, then I see the following options:

1. Provide separate package sets (e.g. `haskell.packages.ghcXYZ` and `haskell.packages.profiling.ghcXYZ`) and selectively enable *both variants* on hydra.nixos.org for appropriate compiler versions, i.e. for the default compiler that's used to build `haskellPackages`, too. This means that users get the non-profiled package set by default, but they can switch to the profiled package set if they wish to do so.

    Pros:
      - Users who wish to use profiling can do so.
      - Users who don't profile see no difference, i.e. they don't have to download larger packages or deal with increased closure sizes, etc.

    Cons: 
     - We let `hydra.nixos.org` compile every library 5 times (static, dynamic in non-profiling package set, static, dynamic without profiling plus static with profiling in the profiling package set). This is going to slow down our builds, no doubt, and it's also doing to slow down other, non-Haskell builds.
     - The amount of data our binary cache has to store increases by a factor of 2.5, approximately, because we upload the profiled packages in addition to the non-profiled ones. Hard-linking the identical files in both variants won't work because `ghc` doesn't produce deterministic binaries across re-builds of the same code.
    
2. We can enable profiling by default in our main package set, `haskellPackages`. 

   Pros:
      - Users who want to profile their code can do so without any manual effort at all -- everything just works.

    Cons: 
     - Hydra has to compile an additional variant of every library, which will increase the build time by a factor of 1.5, approximately. 
     - The disk space and bandwidth requirements on `cache.nixos.org` increase by a factor of ~1.5, too.
     - We increase the build-time and *runtime closure size* of every dynamically linked Haskell derivation (that is almost all of them) by a factor of ~1.5 for *all users*, not just for those who care about profiling. That issue could be mitigated by placing profiling libraries into their own derivation output, but it's not clear whether this can be accomplished easily and the corresponding ticket, https://github.com/NixOS/nixpkgs/issues/4504, has made no progress in the last 2.25 years, so it's not obvious why a working implementation of that feature should pop up out of the blue right now.

Opinions?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22340
