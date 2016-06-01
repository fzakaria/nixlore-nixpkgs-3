From: "cgadski" <cgadski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-analyzer is stuck at 3.4
Date: Wed, 01 Jun 2016 14:52:48 +0000
Message-ID: <15898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15898
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

clang-analyzer on the master branch is currently stuck at 3.4, which means it can't analyze projects written in C++14. I tried updating it in a simple way (https://github.com/MagneticDuck/nixpkgs/tree/clang-analyzer), and it compiles, but it suffers some strange issues at runtime.
### Steps to reproduce

To reproduce the issues with my hasty attempt at updating this tool, fetch my changes made on the 'clang-analyzer' branch of my fork (link above), and try nix-shelling into https://github.com/MagneticDuck/clang-analyzer-test with it.

When using the master nixpkgs expression, clang-analyzer is at version 3.4 and analyzing my test project with `scan-build make` works fine. However, when substituting the master nixpkgs expression with my forked expression, I get a series of errors: https://gist.github.com/MagneticDuck/8a2c503082f0c8f1fbf65ab2690f58b8
## Technical details
- System: NixOS 4.3.6
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre84513.2661511

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15898
