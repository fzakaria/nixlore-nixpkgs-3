From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] netcat-gnu: move to pkgs/tools/networking/netcat
Date: Sat, 28 Apr 2018 00:36:35 +0000
Message-ID: <39634.patch.99b8d106e987@nixpkgs.nixlore.dev>
In-Reply-To: <39634@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634/commits/99b8d106e987b7fcddf4a92bd54e7f2ba8b0006a
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netcat-gnu/default.nix | 17 -----------------
 pkgs/tools/networking/netcat/default.nix     | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 18 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/tools/networking/netcat-gnu/default.nix
 create mode 100644 pkgs/tools/networking/netcat/default.nix

diff --git a/pkgs/tools/networking/netcat-gnu/default.nix b/pkgs/tools/networking/netcat-gnu/default.nix
deleted file mode 100644
index 47ec804e5d48..000000000000
--- a/pkgs/tools/networking/netcat-gnu/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation {
-  name = "netcat-gnu-0.7.1";
-
-  src = fetchurl {
-    url = mirror://sourceforge/netcat/netcat-0.7.1.tar.bz2;
-    sha256 = "1frjcdkhkpzk0f84hx6hmw5l0ynpmji8vcbaxg8h5k2svyxz0nmm";
-  };
-
-  meta = with stdenv.lib; {
-    description = "Utility which reads and writes data across network connections";
-    homepage = http://netcat.sourceforge.net/;
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/networking/netcat/default.nix b/pkgs/tools/networking/netcat/default.nix
new file mode 100644
index 000000000000..47ec804e5d48
--- /dev/null
+++ b/pkgs/tools/networking/netcat/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation {
+  name = "netcat-gnu-0.7.1";
+
+  src = fetchurl {
+    url = mirror://sourceforge/netcat/netcat-0.7.1.tar.bz2;
+    sha256 = "1frjcdkhkpzk0f84hx6hmw5l0ynpmji8vcbaxg8h5k2svyxz0nmm";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Utility which reads and writes data across network connections";
+    homepage = http://netcat.sourceforge.net/;
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31e091b810eb..8e61a555aacd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3877,7 +3877,7 @@ with pkgs;
 
   netcat = netcat-openbsd;
 
-  netcat-gnu = callPackage ../tools/networking/netcat-gnu { };
+  netcat-gnu = callPackage ../tools/networking/netcat { };
 
   netcat-openbsd = callPackage ../tools/networking/netcat-openbsd { };
 
