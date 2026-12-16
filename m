From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libxc: upgrade default version 6 -> 7
Date: Wed, 16 Dec 2026 19:43:55 +0000
Message-ID: <603378.patch.7cebf77907e6@nixpkgs.nixlore.dev>
In-Reply-To: <603378@nixpkgs.nixlore.dev>
References: <603378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603378/commits/7cebf77907e61adb3c6dc6c7e6ed9162934efd83
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216194355.wnIiMVHXUv8DIQsnfl_5Rxu2OkgkSUeyLSTWPgUx5oo@z>

---
 pkgs/by-name/li/libxc/package.nix   | 2 +-
 pkgs/by-name/li/libxc_6/package.nix | 5 +++++
 pkgs/by-name/li/libxc_7/package.nix | 5 -----
 pkgs/top-level/python-packages.nix  | 2 +-
 4 files changed, 7 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/li/libxc_6/package.nix
 delete mode 100644 pkgs/by-name/li/libxc_7/package.nix

diff --git a/pkgs/by-name/li/libxc/package.nix b/pkgs/by-name/li/libxc/package.nix
index 4e7a7b4992fe..b5cbb85b5e21 100644
--- a/pkgs/by-name/li/libxc/package.nix
+++ b/pkgs/by-name/li/libxc/package.nix
@@ -7,7 +7,7 @@
   gfortran,
   perl,
   python3,
-  version ? "6.2.2",
+  version ? "7.2.1",
 }:
 
 let
diff --git a/pkgs/by-name/li/libxc_6/package.nix b/pkgs/by-name/li/libxc_6/package.nix
new file mode 100644
index 000000000000..470fa401c505
--- /dev/null
+++ b/pkgs/by-name/li/libxc_6/package.nix
@@ -0,0 +1,5 @@
+{
+  libxc,
+}:
+
+libxc.override { version = "6.2.2"; }
diff --git a/pkgs/by-name/li/libxc_7/package.nix b/pkgs/by-name/li/libxc_7/package.nix
deleted file mode 100644
index 68e14f1118ef..000000000000
--- a/pkgs/by-name/li/libxc_7/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  libxc,
-}:
-
-libxc.override { version = "7.2.1"; }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..0fcfa0011049 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10078,7 +10078,7 @@ self: super: with self; {
   };
 
   libxc = callPackage ../by-name/li/libxc/python.nix {
-    libxc = pkgs.libxc_7;
+    libxc = pkgs.libxc;
   };
 
   libxml2 =
