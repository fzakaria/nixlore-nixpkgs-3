From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] New package: ZeroTierOne
Date: Sun, 05 Apr 2015 06:59:05 +0000
Message-ID: <7174.patch.bdc7c6366eeb@nixpkgs.nixlore.dev>
In-Reply-To: <7174@nixpkgs.nixlore.dev>
References: <7174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7174/commits/bdc7c6366eebe7a7110ae88135a4be4351676d61
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zerotierone/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/networking/zerotierone/default.nix

diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
new file mode 100644
index 000000000000..78c729678803
--- /dev/null
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, openssl, lzo, zlib, gcc }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  version = "1.0.2";
+  name = "zerotierone";
+
+  src = fetchurl {
+    url = "https://github.com/zerotier/ZeroTierOne/archive/${version}.tar.gz";
+    sha256 = "002ay4f6l9h79j1708klwjvinsv6asv24a0hql85jq27587sv6mq";
+  };
+
+  preConfigure = ''
+      substituteInPlace ./make-linux.mk \
+          --replace 'CC=$(shell which clang gcc cc 2>/dev/null | head -n 1)' "CC=${gcc}/bin/gcc";
+      substituteInPlace ./make-linux.mk \
+          --replace 'CXX=$(shell which clang++ g++ c++ 2>/dev/null | head -n 1)' "CC=${gcc}/bin/g++";
+  '';
+
+  buildInputs = [ openssl lzo zlib gcc ];
+
+  installPhase = ''
+    installBin zerotier-one
+  '';
+
+  meta = {
+    description = "Create flat virtual Ethernet networks of almost unlimited size";
+    homepage = https://www.zerotier.com;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.sjmackenzie ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67cb2877bcce..979dbd95cd77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3229,6 +3229,8 @@ let
 
   zdelta = callPackage ../tools/compression/zdelta { };
 
+  zerotierone = callPackage ../tools/networking/zerotierone { };
+
   zfstools = callPackage ../tools/filesystems/zfstools { };
 
   zile = callPackage ../applications/editors/zile { };
