From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] glibc_multi: fix ldd on x86_64
Date: Tue, 22 Apr 2014 23:00:08 +0000
Message-ID: <2354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2354
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch will fix ldd on x86_64 multi arch systems.

The problem:
ldd will check a given binary against every rtld in a list via $rtld --verify.
Usually this list contains both a path of the 32bit and the 64bit linker.

The problem on NixOS is that these libraries don't correspondent in the same directory since they belong to two different packages--but ldd still thinks so.

That causes that ldd from glibc_multi will only work on 64bit binaries and will exit with "not a dynamic linked library" otherwise.

This fix simply corrects the RTLDLISD variable used in ldd.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2354
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
