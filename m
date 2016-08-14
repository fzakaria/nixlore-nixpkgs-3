From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc8: apply patches to fix https://ghc.haskell.org/trac/ghc/ticket/12130
Date: Sun, 14 Aug 2016 12:39:11 +0000
Message-ID: <17730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17730
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There was a regression in GHC 8.0.1 described in https://ghc.haskell.org/trac/ghc/ticket/12130 that prevents, among other things, Yesod projects to build.

This patch pulls in the fixes from that issue so that we do not need to wait for 8.0.2. @jezen depends on this to move his project forward and he was previously struggling to get all the required libraries to build on 7.10.3. He has confirmed that the patch works.

Patches pulled in:

https://git.haskell.org/ghc.git/commitdiff/4d71cc89b4e9648f3fbb29c8fcd25d725616e265
https://git.haskell.org/ghc.git/commitdiff/2f8cd14fe909a377b3e084a4f2ded83a0e6d44dd

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17730
base-commit: e4b47de69411437a563391a34dda300fee1b006b
