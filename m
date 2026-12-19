From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yoda-with-root: migrate override wrapper to by-name
Date: Sat, 19 Dec 2026 14:03:23 +0000
Message-ID: <604668.patch.036848bf852f@nixpkgs.nixlore.dev>
In-Reply-To: <604668@nixpkgs.nixlore.dev>
References: <604668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604668/commits/036848bf852f5842d44fd4a16783230b351669d8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoda-with-root/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix            |  8 --------
 2 files changed, 10 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/yo/yoda-with-root/package.nix

diff --git a/pkgs/by-name/yo/yoda-with-root/package.nix b/pkgs/by-name/yo/yoda-with-root/package.nix
new file mode 100644
index 000000000000..bf253c48d0b6
--- /dev/null
+++ b/pkgs/by-name/yo/yoda-with-root/package.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  yoda,
+}:
+
+lib.lowPrio (
+  yoda.override {
+    withRootSupport = true;
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..ae859c427fd7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9329,14 +9329,6 @@ with pkgs;
 
   spyder = with python3.pkgs; toPythonApplication spyder;
 
-  ### SCIENCE / PHYSICS
-
-  yoda-with-root = lowPrio (
-    yoda.override {
-      withRootSupport = true;
-    }
-  );
-
   ### MISC
 
   brgenml1lpr = pkgsi686Linux.callPackage ../misc/cups/drivers/brgenml1lpr { };
