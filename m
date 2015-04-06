From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellngPackages.Agda won't build (demands cpphs < 1.19)
Date: Mon, 06 Apr 2015 03:50:41 +0000
Message-ID: <7201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7201
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix-build -A haskellngPackages.Agda` at 7626674 results in
```
...
Dependency zlib -any: using zlib-0.5.4.2
Setup: The program cpphs version >=1.18.6 && <1.19 is required but the version
found at
/nix/store/lnfjbhqsqa279v0bm76afhy73bz0fnmn-haskell-cpphs-1.19/bin/cpphs is
version 1.19
builder for ‘/nix/store/288airpbdqncn0994qw16jqd5zm21pbm-haskell-Agda-2.4.2.2.drv’ failed with exit code 1
```
Maybe this can be fixed in a way similar to https://github.com/NixOS/nixpkgs/commit/6644bca846a8b67fe2ba4c3a9de51009e84c37fa which fixed https://github.com/NixOS/nixpkgs/issues/7014 (before I re-opened it).

Paging @peti and @ocharles because they seem to know what's going on with haskell-ng and versions :-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7201
