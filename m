From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:05 +0000
Message-ID: <72244.patch.1f01e076eff8@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/1f01e076eff8c1d9c8f3695648bd239b4fc2096d
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs-ng/README.md | 21 -------------------
 .../development/compilers/ghcjs-ng/README.org | 18 ++++++++++++++++
 2 files changed, 18 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghcjs-ng/README.md
 create mode 100644 pkgs/development/compilers/ghcjs-ng/README.org

diff --git a/pkgs/development/compilers/ghcjs-ng/README.md b/pkgs/development/compilers/ghcjs-ng/README.md
deleted file mode 100644
index 99ad980c965e..000000000000
--- a/pkgs/development/compilers/ghcjs-ng/README.md
+++ /dev/null
@@ -1,21 +0,0 @@
-New build system for GHCJS 8.2
----
-
-`ghcjs-8.2` reworked the build system, and now comes with its own
-small package set of dependencies. This involves autogenerating
-several sources and cabal files, based on a GHC
-checkout. `callCabal2nix` is off limits, since we don't like "import
-from derivation" in nixpkgs. So there is a derivation that builds the
-nix expression that should be checked in whenever GHCJS is updated.
-
-Updating
----
-
-```
-$ nix-prefetch-git https://github.com/ghcjs/ghcjs --rev refs/heads/ghc-8.4 \
-  | jq '{ url, rev, fetchSubmodules, sha256 }' \
-  > 8.4/git.json
-$ cat $(nix-build ../../../.. -A haskell.compiler.ghcjs82.genStage0 --no-out-link) > 8.4/stage0.nix
-$ cabal2nix --compiler ghcjs git://github.com/ghcjs/ghcjs-base > ghcjs-base.nix
-```
-
diff --git a/pkgs/development/compilers/ghcjs-ng/README.org b/pkgs/development/compilers/ghcjs-ng/README.org
new file mode 100644
index 000000000000..1f1e7b5ff07b
--- /dev/null
+++ b/pkgs/development/compilers/ghcjs-ng/README.org
@@ -0,0 +1,18 @@
+** New build system for GHCJS 8.2
+
+=ghcjs-8.2= reworked the build system, and now comes with its own small
+package set of dependencies. This involves autogenerating several
+sources and cabal files, based on a GHC checkout. =callCabal2nix= is off
+limits, since we don't like "import from derivation" in nixpkgs. So
+there is a derivation that builds the nix expression that should be
+checked in whenever GHCJS is updated.
+
+** Updating
+
+#+BEGIN_EXAMPLE
+  $ nix-prefetch-git https://github.com/ghcjs/ghcjs --rev refs/heads/ghc-8.4 \
+    | jq '{ url, rev, fetchSubmodules, sha256 }' \
+    > 8.4/git.json
+  $ cat $(nix-build ../../../.. -A haskell.compiler.ghcjs82.genStage0 --no-out-link) > 8.4/stage0.nix
+  $ cabal2nix --compiler ghcjs git://github.com/ghcjs/ghcjs-base > ghcjs-base.nix
+#+END_EXAMPLE
