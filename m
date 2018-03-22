From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] libdmg-hfsplus: init at 2016-01-31
Date: Thu, 22 Mar 2018 02:55:09 +0000
Message-ID: <37606.patch.d15ae95e6c53@nixpkgs.nixlore.dev>
In-Reply-To: <37606@nixpkgs.nixlore.dev>
References: <37606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37606/commits/d15ae95e6c53e7eb0b111789a56b626b398f655c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this fork to fix extraction on Linux.
---
 .../filesystems/libdmg-hfsplus/default.nix    | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/filesystems/libdmg-hfsplus/default.nix

diff --git a/pkgs/tools/filesystems/libdmg-hfsplus/default.nix b/pkgs/tools/filesystems/libdmg-hfsplus/default.nix
new file mode 100644
index 000000000000..6ed0e8ce4bee
--- /dev/null
+++ b/pkgs/tools/filesystems/libdmg-hfsplus/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, cmake, zlib, bzip2, libpng, openssl }:
+
+stdenv.mkDerivation rec {
+  name = "libdmg-hfsplus-${version}";
+  version = "2016-01-31";
+
+  src = fetchFromGitHub {
+    owner = "andreas56";
+    repo = "libdmg-hfsplus";
+    rev = "81dd75fd1549b24bf8af9736ac25518b367e6b63";
+    sha256 = "0109zmz7nkydkrka98wmj0bjkskmxghw0k39a60ampywmsdi1vkh";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ zlib bzip2 libpng openssl ];
+
+  meta = with stdenv.lib; src.meta // {
+    description = "Portable libraries and utilities that manipulate HFS+ volumes and Apple's DMG images";
+    license     = licenses.gpl3Plus;
+    platforms   = with platforms; linux ++ darwin;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7f11de15d98..ffccab827e6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3195,6 +3195,8 @@ with pkgs;
 
   libcpuid = callPackage ../tools/misc/libcpuid { };
 
+  libdmg-hfsplus = callPackage ../tools/filesystems/libdmg-hfsplus { };
+
   libscrypt = callPackage ../development/libraries/libscrypt { };
 
   libcloudproviders = callPackage ../development/libraries/libcloudproviders { };
