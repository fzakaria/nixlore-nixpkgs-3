From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] retroarch-free: migrate wrapper to by-name
Date: Thu, 31 Dec 2026 17:38:08 +0000
Message-ID: <609909.patch.b250ab7f670f@nixpkgs.nixlore.dev>
In-Reply-To: <609909@nixpkgs.nixlore.dev>
References: <609909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609909/commits/b250ab7f670fd086a9cf96fec594ced0bf758795
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-free/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix            |  8 --------
 2 files changed, 13 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/re/retroarch-free/package.nix

diff --git a/pkgs/by-name/re/retroarch-free/package.nix b/pkgs/by-name/re/retroarch-free/package.nix
new file mode 100644
index 000000000000..11b369b2d2ab
--- /dev/null
+++ b/pkgs/by-name/re/retroarch-free/package.nix
@@ -0,0 +1,13 @@
+{
+  stdenv,
+  lib,
+  retroarch,
+}:
+
+# includes only cores for platform with free licenses
+retroarch.withCores (
+  cores:
+  lib.filter (
+    c: (c ? libretroCore) && (lib.meta.availableOn stdenv.hostPlatform c) && (!c.meta.unfree)
+  ) (lib.attrValues cores)
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c1e7a295295..5638a3d66412 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1102,14 +1102,6 @@ with pkgs;
 
   retroarch = wrapRetroArch { };
 
-  # includes only cores for platform with free licenses
-  retroarch-free = retroarch.withCores (
-    cores:
-    lib.filter (
-      c: (c ? libretroCore) && (lib.meta.availableOn stdenv.hostPlatform c) && (!c.meta.unfree)
-    ) (lib.attrValues cores)
-  );
-
   # includes all cores for platform (including ones with non-free licenses)
   retroarch-full = retroarch.withCores (
     cores:
