From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] txt2man: new package
Date: Thu, 06 Jun 2013 17:41:16 +0000
Message-ID: <597.patch.aaac7100c8fe@nixpkgs.nixlore.dev>
In-Reply-To: <597@nixpkgs.nixlore.dev>
References: <597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597/commits/aaac7100c8fe3745c370fdd449d4ff033bb2515e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

txt2man converts flat ASCII text to man page format. (Solfege, which is
added in the next commit, needs this.)
---
 pkgs/tools/misc/txt2man/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/misc/txt2man/default.nix

diff --git a/pkgs/tools/misc/txt2man/default.nix b/pkgs/tools/misc/txt2man/default.nix
new file mode 100644
index 000000000000..3b7730347ac5
--- /dev/null
+++ b/pkgs/tools/misc/txt2man/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "txt2man-1.5.6";
+
+  src = fetchurl {
+    url = "http://mvertes.free.fr/download/${name}.tar.gz";
+    sha256 = "0ammlb4pwc4ya1kc9791vjl830074zrpfcmzc18lkcqczp2jaj4q";
+  };
+
+  preConfigure = ''
+    makeFlags=prefix="$out"
+  '';
+
+  meta = { 
+    description = "Convert flat ASCII text to man page format";
+    homepage = http://mvertes.free.fr/;
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ bjornfor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60cdaa237b1e..93837cb6ee1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1737,6 +1737,8 @@ let
 
   ttf2pt1 = callPackage ../tools/misc/ttf2pt1 { };
 
+  txt2man = callPackage ../tools/misc/txt2man { };
+
   ucl = callPackage ../development/libraries/ucl { };
 
   udftools = callPackage ../tools/filesystems/udftools {};
