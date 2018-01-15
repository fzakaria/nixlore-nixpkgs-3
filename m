From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hyperscan: init at 4.6.0
Date: Mon, 15 Jan 2018 06:42:49 +0000
Message-ID: <33886.patch.a0854a8230dc@nixpkgs.nixlore.dev>
In-Reply-To: <33886@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886/commits/a0854a8230dc35c26276a4c1ee1882b42955cc37
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/hyperscan/default.nix           | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/libraries/hyperscan/default.nix

diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
new file mode 100644
index 000000000000..30827c9048cc
--- /dev/null
+++ b/pkgs/development/libraries/hyperscan/default.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, fetchurl
+, pkgconfig
+, boost
+, cmake
+, python
+, ragel
+}:
+
+let
+
+in
+stdenv.mkDerivation rec {
+  name = "hyperscan-${version}";
+  version = "4.6.0";
+
+  src = fetchurl {
+    url = "https://github.com/intel/hyperscan/archive/v${version}.tar.gz";
+    sha256 = "05d8zpjcm13lldkzcxafkabllzgv10nrhgfazsrag9l2bqpgryqd";
+  };
+
+  nativeBuildInputs = [
+    boost
+    cmake
+    pkgconfig
+    python
+    ragel
+  ];
+
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    "-DBUILD_AVX512=ON"
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://01.org/hyperscan;
+    description = "A high-performance multiple regex matching library";
+    license = [ licenses.bsd3 licenses.bsd2 licenses.boost ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ad77d0f98a8..2fa9aa28fdc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15474,6 +15474,8 @@ with pkgs;
 
   hydrogen = callPackage ../applications/audio/hydrogen { };
 
+  hyperscan = callPackage ../development/libraries/hyperscan { };
+
   hyper = callPackage ../applications/misc/hyper { inherit (gnome2) GConf; };
   hyperterm = self.hyper;
 
