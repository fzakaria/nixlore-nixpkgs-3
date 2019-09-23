From: "dsprenkels" <dsprenkels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tamarin-prover doesn't compile: No instance for (Bin.Binary ZonedTime)
Date: Mon, 23 Sep 2019 12:07:42 +0000
Message-ID: <69292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69292
X-GitHub-Login: dsprenkels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`tamarin-prover` does not compile. The compiler errors on `src/Web/Types.hs` with a `No instance for (Bin.Binary ZonedTime)` error.

**To Reproduce**
Steps to reproduce the behavior:
1. Execute `nix-env --install tamarin-prover`

**Expected behavior**
The tamarin prover application should be successfully be installed.

**Additional context**

- Building the same version of the package, using the [build-from-source](https://tamarin-prover.github.io/manual/book/002_installation.html#sec:LinuxSrcInstall) method works fine.
- This error has also been [found](https://hydra.nixos.org/build/100468880/nixlog/1) by hydra.
- The reported error is:
```
[12 of 18] Compiling Web.Types        ( src/Web/Types.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Web/Types.o )

src/Web/Types.hs:172:24: error:
    • No instance for (Bin.Binary ZonedTime)
        arising from the 'deriving' clause of a data type declaration
      Possible fix:
        use a standalone 'deriving instance' declaration,
          so you can specify the instance context yourself
    • When deriving the instance for (Bin.Binary TheoryInfo)
    |
172 |   } deriving (Generic, Bin.Binary)
    |                        ^^^^^^^^^^

src/Web/Types.hs:185:24: error:
    • No instance for (Bin.Binary ZonedTime)
        arising from the 'deriving' clause of a data type declaration
      Possible fix:
        use a standalone 'deriving instance' declaration,
          so you can specify the instance context yourself
    • When deriving the instance for (Bin.Binary DiffTheoryInfo)
    |
185 |   } deriving (Generic, Bin.Binary)
    |                        ^^^^^^^^^^

builder for '/nix/store/vcxb0jbqhzbfv0wyhrsnx07psrs7qh3v-tamarin-prover-1.4.1.drv' failed with exit code 1
error: build of '/nix/store/vcxb0jbqhzbfv0wyhrsnx07psrs7qh3v-tamarin-prover-1.4.1.drv' failed
```
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
$ nix run nixpkgs.nix-info -c nix-info -m
error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found
```
^ `nix-env` was installed in userspace.

<!--
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
-->

Cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69292
