From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] retroarch-full: migrate wrapper to by-name
Date: Thu, 31 Dec 2026 17:38:09 +0000
Message-ID: <609909.patch.7ea8eefe458d@nixpkgs.nixlore.dev>
In-Reply-To: <609909@nixpkgs.nixlore.dev>
References: <609909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609909/commits/7ea8eefe458d527c11589abc0c486cd3b7746df7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-full/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix            |  8 --------
 2 files changed, 13 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/re/retroarch-full/package.nix

diff --git a/pkgs/by-name/re/retroarch-full/package.nix b/pkgs/by-name/re/retroarch-full/package.nix
new file mode 100644
index 000000000000..0a42ac620f54
--- /dev/null
+++ b/pkgs/by-name/re/retroarch-full/package.nix
@@ -0,0 +1,13 @@
+{
+  stdenv,
+  lib,
+  retroarch,
+}:
+
+# includes all cores for platform (including ones with non-free licenses)
+retroarch.withCores (
+  cores:
+  lib.filter (c: (c ? libretroCore) && (lib.meta.availableOn stdenv.hostPlatform c)) (
+    lib.attrValues cores
+  )
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5638a3d66412..b781e2dbe734 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1102,14 +1102,6 @@ with pkgs;
 
   retroarch = wrapRetroArch { };
 
-  # includes all cores for platform (including ones with non-free licenses)
-  retroarch-full = retroarch.withCores (
-    cores:
-    lib.filter (c: (c ? libretroCore) && (lib.meta.availableOn stdenv.hostPlatform c)) (
-      lib.attrValues cores
-    )
-  );
-
   tw = ocamlPackages.tw;
 
   wrapRetroArch = retroarch-bare.wrapper;
