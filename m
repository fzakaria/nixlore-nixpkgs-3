From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC segfault/bus error on aarch64
Date: Thu, 10 May 2018 20:16:43 +0000
Message-ID: <40301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40301
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation for ghc821Binary [mentions here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/ghc/8.2.1-binary.nix#L161) that GHC segfaults on aarch64. Seems accurate; simple packages build alright and the resulting binaries seem to work, but larger packages tend to fail with a segfault or a bus error. For example, `hello` builds just fine:

```
nix-build -E "with import ./default.nix {}; haskell.packages.ghc821Binary.hello"
```

But building `hscolour` consistently segfaults:

```
nix-build -E "with import ./default.nix {}; haskell.packages.ghc821Binary.hscolour"
```

The failure is non-deterministic. If you're patient, something like this will eventually succeed!

```
until $(nix-build -E "with import ./default.nix {}; haskell.packages.ghc821Binary.hscolour"); do echo "retrying..."; sleep 5; done
```

I'm using an Nvidia Jetson TX2 with Nvidia's Ubuntu-based distro.
```
nvidia@tegra-ubuntu:~$ uname -a
Linux tegra-ubuntu 4.4.38-tegra #1 SMP PREEMPT Fri Jul 28 09:55:22 PDT 2017 aarch64 aarch64 aarch64 GNU/Linux
```

I wasn't able to find an issue in the GHC Trac for this (although it's likely I missed something) so I wonder if it's Nix-specific? @bgamari @Ericson2314 @dtzWill I'm curious if you've encountered this.

Things I'd like to try; maybe GHCHQ has fixed this?

- [x] Upstream's binary GHC 8.2.2: same behavior as upstream's binary GHC 8.2.1.
- [x] Nix's GHC 8.2.2 bootstrapped with upstream's binary GHC 8.2.2: can't build with broken 8.2.2.
- [x] Upstream's binary GHC 8.4.1: same behavior as upstream's binary GHC 8.2.2.
- [x] Nix's GHC 8.4.1 bootstrapped with upstream's binary GHC 8.4.1: can't build with broken 8.4.1
- [x] Upstream's binary GHC 8.4.2: also segfaults.
- [x] Nix's GHC 8.4.2 bootstrapped with upstream's binary GHC 8.4.2: can't build with broken 8.4.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40301
