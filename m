From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vscode-extensions: fix some nits
Date: Wed, 12 Dec 2018 19:59:43 +0000
Message-ID: <51921.patch.58cc35555215@nixpkgs.nixlore.dev>
In-Reply-To: <51921@nixpkgs.nixlore.dev>
References: <51921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51921/commits/58cc35555215ecce2ec5280b63f698ef6625b647
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix       | 27 ++++---------------
 .../misc/vscode-extensions/github/default.nix | 23 ----------------
 pkgs/misc/vscode-extensions/nix/default.nix   | 22 +++++++++++++++
 .../pull-request-github/default.nix           | 23 ++++++++++++++++
 4 files changed, 50 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/misc/vscode-extensions/github/default.nix
 create mode 100644 pkgs/misc/vscode-extensions/nix/default.nix
 create mode 100644 pkgs/misc/vscode-extensions/pull-request-github/default.nix

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 15465142667b..ec4bb2ee5e93 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -11,28 +11,11 @@ in
 # "${mktplcRef.publisher}.${mktplcRef.name}".
 #
 rec {
-  bbenoist.Nix = buildVscodeMarketplaceExtension {
-    mktplcRef = {
-        name = "Nix";
-        publisher = "bbenoist";
-        version = "1.0.1";
-        sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
-    };
-    meta = with stdenv.lib; {
-      license = licenses.mit;
-    };
-  };
-
-  ms-vscode.cpptools = callPackage ./cpptools {};
-
-  ms-python.python = callPackage ./python {};
-
   WakaTime.vscode-wakatime = callPackage ./wakatime {};
-
-  vscodevim.vim = callPackage ./vim {};
-
-  github.vscode-pull-request-github = callPackage ./github {};
-
   akamud.vscode-theme-onelight = callPackage ./theme-onelight {};
-
+  bbenoist.Nix = callPackage ./nix {};
+  github.vscode-pull-request-github = callPackage ./pull-request-github {};
+  ms-python.python = callPackage ./python {};
+  ms-vscode.cpptools = callPackage ./cpptools {};
+  vscodevim.vim = callPackage ./vim {};
 }
diff --git a/pkgs/misc/vscode-extensions/github/default.nix b/pkgs/misc/vscode-extensions/github/default.nix
deleted file mode 100644
index 906731c9a3c2..000000000000
--- a/pkgs/misc/vscode-extensions/github/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, vscode-utils }:
-
-let
-  inherit (vscode-utils) buildVscodeMarketplaceExtension;
-in
-  buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      name = "vscode-pull-request-github";
-      publisher = "github";
-      version = "0.3.1";
-      sha256 = "16d8lkq0jyv4n9cysrmzlfi32bdy96dx3qsq4w971yr3r9xhqhzx";
-    };
-
-    meta = with stdenv.lib; {
-      description = ''
-        Pull Request Provider for GitHub
-      '';
-      license = licenses.mit;
-      maintainers = with maintainers; [
-        garbas
-      ];
-    };
-  }
diff --git a/pkgs/misc/vscode-extensions/nix/default.nix b/pkgs/misc/vscode-extensions/nix/default.nix
new file mode 100644
index 000000000000..49e5338549d6
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/nix/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, vscode-utils }:
+
+let
+  inherit (vscode-utils) buildVscodeMarketplaceExtension;
+in
+  buildVscodeMarketplaceExtension {
+    mktplcRef = {
+        name = "Nix";
+        publisher = "bbenoist";
+        version = "1.0.1";
+        sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
+    };
+    meta = with stdenv.lib; {
+      description = ''
+        Pull Request Provider for GitHub
+      '';
+      license = licenses.mit;
+      maintainers = with maintainers; [
+        garbas
+      ];
+    };
+  }
diff --git a/pkgs/misc/vscode-extensions/pull-request-github/default.nix b/pkgs/misc/vscode-extensions/pull-request-github/default.nix
new file mode 100644
index 000000000000..906731c9a3c2
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/pull-request-github/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, vscode-utils }:
+
+let
+  inherit (vscode-utils) buildVscodeMarketplaceExtension;
+in
+  buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-pull-request-github";
+      publisher = "github";
+      version = "0.3.1";
+      sha256 = "16d8lkq0jyv4n9cysrmzlfi32bdy96dx3qsq4w971yr3r9xhqhzx";
+    };
+
+    meta = with stdenv.lib; {
+      description = ''
+        Pull Request Provider for GitHub
+      '';
+      license = licenses.mit;
+      maintainers = with maintainers; [
+        garbas
+      ];
+    };
+  }
