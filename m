From: "Alec Snyder" <linuxbash8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] git-town: init as 7.2.0 remove unneeded install.bash
Date: Sun, 27 Jan 2019 21:37:12 +0000
Message-ID: <54732.patch.a641ca13d97f@nixpkgs.nixlore.dev>
In-Reply-To: <54732@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732/commits/a641ca13d97ff588b4610039419cf725eb32346e
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/git-town/install.bash | 22 ----------------------
 1 file changed, 22 deletions(-)
 delete mode 100755 pkgs/tools/misc/git-town/install.bash

diff --git a/pkgs/tools/misc/git-town/install.bash b/pkgs/tools/misc/git-town/install.bash
deleted file mode 100755
index 4dd34d56062e..000000000000
--- a/pkgs/tools/misc/git-town/install.bash
+++ /dev/null
@@ -1,22 +0,0 @@
-#!/bin/bash
-
-source $stdenv/setup
-
-export PATH=$go/bin:$PATH
-mkdir -p go/src/github.com/Originate
-mkdir -p go/bin
-
-export GOPATH=`pwd`/go
-
-tar xf $src
-mv git-town-$version $GOPATH/src/github.com/Originate/git-town
-
-cd $GOPATH/src/github.com/Originate/git-town
-
-# make setup
-make build
-
-mkdir -p $out/bin
-install -m 0555 $GOPATH/bin/git-town $out/bin
-
-
