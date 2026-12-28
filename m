From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyremctl: rename from remctl
Date: Mon, 28 Dec 2026 06:14:18 +0000
Message-ID: <608362.patch.0b70f33417f8@nixpkgs.nixlore.dev>
In-Reply-To: <608362@nixpkgs.nixlore.dev>
References: <608362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608362/commits/0b70f33417f80d989b4bafaf2264da3b07962d4d
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match upstream's library name
---
 .../python-modules/pyremctl/default.nix        | 18 ++++++++++++++++++
 .../python-modules/remctl/default.nix          | 17 -----------------
 pkgs/top-level/python-aliases.nix              |  1 +
 pkgs/top-level/python-packages.nix             |  4 ++--
 4 files changed, 21 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyremctl/default.nix
 delete mode 100644 pkgs/development/python-modules/remctl/default.nix

diff --git a/pkgs/development/python-modules/pyremctl/default.nix b/pkgs/development/python-modules/pyremctl/default.nix
new file mode 100644
index 000000000000..b4a883edf660
--- /dev/null
+++ b/pkgs/development/python-modules/pyremctl/default.nix
@@ -0,0 +1,18 @@
+{
+  buildPythonPackage,
+  remctl-c, # remctl from pkgs, not from pythonPackages
+}:
+
+buildPythonPackage {
+  pname = "pyremctl";
+  format = "setuptools";
+
+  inherit (remctl-c)
+    meta
+    src
+    version
+    ;
+  setSourceRoot = "sourceRoot=$(echo */python)";
+
+  buildInputs = [ remctl-c ];
+}
diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
deleted file mode 100644
index 908334b1cfe1..000000000000
--- a/pkgs/development/python-modules/remctl/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{
-  buildPythonPackage,
-  remctl-c, # remctl from pkgs, not from pythonPackages
-}:
-
-buildPythonPackage {
-  format = "setuptools";
-  inherit (remctl-c)
-    meta
-    pname
-    src
-    version
-    ;
-  setSourceRoot = "sourceRoot=$(echo */python)";
-
-  buildInputs = [ remctl-c ];
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c387956404d8..4591f2d7162b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -747,6 +747,7 @@ mapAliases {
   readme_renderer = throw "'readme_renderer' has been renamed to/replaced by 'readme-renderer'"; # Converted to throw 2025-10-29
   readthedocs-sphinx-ext = throw "'readthedocs-sphinx-ext' has been removed because it was archived upstream."; # added 2025-12-03
   recursivePthLoader = throw "'recursivePthLoader' has been renamed to/replaced by 'recursive-pth-loader'"; # Converted to throw 2025-10-29
+  remctl = warnAlias "'remctl' has been renamed to 'pyremctl'" pyremctl; # added 2026-12-28
   repeated_test = throw "'repeated_test' has been renamed to/replaced by 'repeated-test'"; # Converted to throw 2025-10-29
   repoze_lru = throw "'repoze_lru' has been renamed to/replaced by 'repoze-lru'"; # Converted to throw 2025-10-29
   repoze_sphinx_autointerface = throw "'repoze_sphinx_autointerface' has been renamed to/replaced by 'repoze-sphinx-autointerface'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b12fa0adba8a..5d342a9ccdc4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16497,6 +16497,8 @@ self: super: with self; {
 
   pyrejseplan = callPackage ../development/python-modules/pyrejseplan { };
 
+  pyremctl = callPackage ../development/python-modules/pyremctl { remctl-c = pkgs.remctl; };
+
   pyrender = callPackage ../development/python-modules/pyrender {
     inherit (pkgs) mesa;
   };
@@ -18509,8 +18511,6 @@ self: super: with self; {
 
   rembg = callPackage ../development/python-modules/rembg { };
 
-  remctl = callPackage ../development/python-modules/remctl { remctl-c = pkgs.remctl; };
-
   remi = callPackage ../development/python-modules/remi { };
 
   remote-pdb = callPackage ../development/python-modules/remote-pdb { };
