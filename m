From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:00:48 +0000
Message-ID: <72244.patch.7e0d64cd265d@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/7e0d64cd265d5c54462b5fa67fc7696703290d46
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/crystal.section.md  | 71 ----------------
 doc/languages-frameworks/crystal.section.org | 86 ++++++++++++++++++++
 2 files changed, 86 insertions(+), 71 deletions(-)
 delete mode 100644 doc/languages-frameworks/crystal.section.md
 create mode 100644 doc/languages-frameworks/crystal.section.org

diff --git a/doc/languages-frameworks/crystal.section.md b/doc/languages-frameworks/crystal.section.md
deleted file mode 100644
index 07bfc65a553f..000000000000
--- a/doc/languages-frameworks/crystal.section.md
+++ /dev/null
@@ -1,71 +0,0 @@
-# Crystal
-
-## Building a Crystal package
-
-This section uses [Mint](https://github.com/mint-lang/mint) as an example for how to build a Crystal package.
-
-If the Crystal project has any dependencies, the first step is to get a `shards.nix` file encoding those. Get a copy of the project and go to its root directory such that its `shard.lock` file is in the current directory, then run `crystal2nix` in it
-```bash
-$ git clone https://github.com/mint-lang/mint
-$ cd mint
-$ git checkout 0.5.0
-$ nix-shell -p crystal2nix --run crystal2nix
-```
-
-This should have generated a `shards.nix` file.
-
-Next create a Nix file for your derivation and use `pkgs.crystal.buildCrystalPackage` as follows:
-```nix
-with import <nixpkgs> {};
-crystal.buildCrystalPackage rec {
-  pname = "mint";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "mint-lang";
-    repo = "mint";
-    rev = version;
-    sha256 = "0vxbx38c390rd2ysvbwgh89v2232sh5rbsp3nk9wzb70jybpslvl";
-  };
-
-  # Insert the path to your shards.nix file here
-  shardsFile = ./shards.nix;
-
-  ...
-}
-```
-
-This won't build anything yet, because we haven't told it what files build. We can specify a mapping from binary names to source files with the `crystalBinaries` attribute. The project's compilation instructions should show this. For Mint, the binary is called "mint", which is compiled from the source file `src/mint.cr`, so we'll specify this as follows:
-
-```nix
-  crystalBinaries.mint.src = "src/mint.cr";
-
-  # ...
-```
-
-Additionally you can override the default `crystal build` options (which are currently `--release --progress --no-debug --verbose`) with
-
-```nix
-  crystalBinaries.mint.options = [ "--release" "--verbose" ];
-```
-
-Depending on the project, you might need additional steps to get it to compile successfully. In Mint's case, we need to link against openssl, so in the end the Nix file looks as follows:
-
-```nix
-with import <nixpkgs> {};
-crystal.buildCrystalPackage rec {
-  version = "0.5.0";
-  pname = "mint";
-  src = fetchFromGitHub {
-    owner = "mint-lang";
-    repo = "mint";
-    rev = version;
-    sha256 = "0vxbx38c390rd2ysvbwgh89v2232sh5rbsp3nk9wzb70jybpslvl";
-  };
-
-  shardsFile = ./shards.nix;
-  crystalBinaries.mint.src = "src/mint.cr";
-
-  buildInputs = [ openssl_1_0_2 ];
-}
-```
diff --git a/doc/languages-frameworks/crystal.section.org b/doc/languages-frameworks/crystal.section.org
new file mode 100644
index 000000000000..c36919633eea
--- /dev/null
+++ b/doc/languages-frameworks/crystal.section.org
@@ -0,0 +1,86 @@
+* Crystal
+
+** Building a Crystal package
+
+This section uses [[https://github.com/mint-lang/mint][Mint]] as an
+example for how to build a Crystal package.
+
+If the Crystal project has any dependencies, the first step is to get a
+=shards.nix= file encoding those. Get a copy of the project and go to
+its root directory such that its =shard.lock= file is in the current
+directory, then run =crystal2nix= in it
+
+#+BEGIN_SRC sh
+  $ git clone https://github.com/mint-lang/mint
+  $ cd mint
+  $ git checkout 0.5.0
+  $ nix-shell -p crystal2nix --run crystal2nix
+#+END_SRC
+
+This should have generated a =shards.nix= file.
+
+Next create a Nix file for your derivation and use
+=pkgs.crystal.buildCrystalPackage= as follows:
+
+#+BEGIN_EXAMPLE
+  with import <nixpkgs> {};
+  crystal.buildCrystalPackage rec {
+    pname = "mint";
+    version = "0.5.0";
+
+    src = fetchFromGitHub {
+      owner = "mint-lang";
+      repo = "mint";
+      rev = version;
+      sha256 = "0vxbx38c390rd2ysvbwgh89v2232sh5rbsp3nk9wzb70jybpslvl";
+    };
+
+    # Insert the path to your shards.nix file here
+    shardsFile = ./shards.nix;
+
+    ...
+  }
+#+END_EXAMPLE
+
+This won't build anything yet, because we haven't told it what files
+build. We can specify a mapping from binary names to source files with
+the =crystalBinaries= attribute. The project's compilation instructions
+should show this. For Mint, the binary is called "mint", which is
+compiled from the source file =src/mint.cr=, so we'll specify this as
+follows:
+
+#+BEGIN_EXAMPLE
+    crystalBinaries.mint.src = "src/mint.cr";
+
+    # ...
+#+END_EXAMPLE
+
+Additionally you can override the default =crystal build= options (which
+are currently =--release --progress --no-debug --verbose=) with
+
+#+BEGIN_EXAMPLE
+    crystalBinaries.mint.options = [ "--release" "--verbose" ];
+#+END_EXAMPLE
+
+Depending on the project, you might need additional steps to get it to
+compile successfully. In Mint's case, we need to link against openssl,
+so in the end the Nix file looks as follows:
+
+#+BEGIN_EXAMPLE
+  with import <nixpkgs> {};
+  crystal.buildCrystalPackage rec {
+    version = "0.5.0";
+    pname = "mint";
+    src = fetchFromGitHub {
+      owner = "mint-lang";
+      repo = "mint";
+      rev = version;
+      sha256 = "0vxbx38c390rd2ysvbwgh89v2232sh5rbsp3nk9wzb70jybpslvl";
+    };
+
+    shardsFile = ./shards.nix;
+    crystalBinaries.mint.src = "src/mint.cr";
+
+    buildInputs = [ openssl_1_0_2 ];
+  }
+#+END_EXAMPLE
