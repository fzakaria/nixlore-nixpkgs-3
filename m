From: "Ignat Loskutov" <loskutov@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libxml++: add 3.0.0
Date: Mon, 26 Sep 2016 03:21:04 +0000
Message-ID: <18969.patch.fc7c571dcee8@nixpkgs.nixlore.dev>
In-Reply-To: <18969@nixpkgs.nixlore.dev>
References: <18969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18969/commits/fc7c571dcee83881ebda2fea63d8178710a6bd44
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxmlxx/v3.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  1 +
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/libraries/libxmlxx/v3.nix

diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
new file mode 100644
index 000000000000..e665cfdea6fd
--- /dev/null
+++ b/pkgs/development/libraries/libxmlxx/v3.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl
+, pkgconfig, libxml2, glibmm, perl }:
+stdenv.mkDerivation rec {
+  name = "libxml++-3.0.0";
+  src = fetchurl {
+    url = "mirror://gnome/sources/libxml++/3.0/${name}.tar.xz";
+    sha256 = "0lkrajbdys5f6w6qwfijih3hnbk4c6809qx2mmxkb7bj2w269wrg";
+  };
+
+  buildInputs = [ pkgconfig glibmm perl ];
+
+  propagatedBuildInputs = [ libxml2 ];
+
+  meta = {
+    homepage = http://libxmlplusplus.sourceforge.net/;
+    description = "C++ wrapper for the libxml2 XML parser library, version 3";
+    license = "LGPLv2+";
+    maintainers = with stdenv.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fb51b69a7ec..78a273a0397a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8893,6 +8893,7 @@ in
   };
 
   libxmlxx = callPackage ../development/libraries/libxmlxx { };
+  libxmlxx3 = callPackage ../development/libraries/libxmlxx/v3.nix { };
 
   libxmp = callPackage ../development/libraries/libxmp { };
 
