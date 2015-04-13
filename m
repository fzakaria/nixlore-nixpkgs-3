From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/45] wiredtiger: Add derivation
Date: Mon, 13 Apr 2015 09:07:46 +0000
Message-ID: <7357.patch.4e386574d699@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357/commits/4e386574d699dff9c5f83ca815fd7d6e1e547e08
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/wiredtiger/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/libraries/wiredtiger/default.nix

diff --git a/pkgs/development/libraries/wiredtiger/default.nix b/pkgs/development/libraries/wiredtiger/default.nix
new file mode 100644
index 000000000000..7c9829af7710
--- /dev/null
+++ b/pkgs/development/libraries/wiredtiger/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, automake, autoconf, libtool
+, bzip2, snappy, zlib, db
+}:
+
+stdenv.mkDerivation rec {
+  name = "wiredtiger-${version}";
+  version = "2.5.2";
+
+  src = fetchFromGitHub {
+    repo = "wiredtiger";
+    owner = "wiredtiger";
+    rev = version;
+    sha256 = "1rk26gfs4zpz88mkbdkhz65q4admpgf46x5zsnghl0ndirmnvq3p";
+  };
+
+  nativeBuildInputs = [ automake autoconf libtool ];
+  buildInputs = [ bzip2 snappy zlib db ];
+
+  configureFlags = [
+    "--with-berkeleydb=${db}"
+    "--enable-bzip2"
+    "--enable-leveldb"
+    "--enable-snappy"
+    "--enable-zlib"
+  ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://wiredtiger.com/;
+    description = "";
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ wkennington ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 683564eb12c0..a2eec8646385 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7746,6 +7746,8 @@ let
 
   wildmidi = callPackage ../development/libraries/wildmidi { };
 
+  wiredtiger = callPackage ../development/libraries/wiredtiger { };
+
   wvstreams = callPackage ../development/libraries/wvstreams { };
 
   wxGTK = wxGTK28;
