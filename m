From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libncurses.so.5 link disappeared from ncurses derivation after "staging" merge
Date: Mon, 11 May 2015 15:43:57 +0000
Message-ID: <7810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7810
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary version of GHC 6.10.2 is broken in `master`. That compiler is used to bootstrap GHC 6.10.4 and 6.12.3, which means that those compilers (and their respective package sets) are now broken, too.

The error seems relatively harmless. The build succeeds, but the resulting GHC binary doesn't work. Citing from http://hydra.cryp.to/build/815012/log/raw:

> /nix/store/ir0ip3jiivcwcg4zdzf6rj616f4pnpr7-ghc-6.10.2-binary/lib/ghc-6.10.2/ghc: error while loading shared libraries: libncurses.so.5: cannot open shared object file: No such file or directory

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7810
