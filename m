From: "Julien Dehos" <dehos@lisic.univ-littoral.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppcms: init at 1.0.5
Date: Wed, 24 Aug 2016 08:26:10 +0000
Message-ID: <17951.patch.eac69059fca4@nixpkgs.nixlore.dev>
In-Reply-To: <17951@nixpkgs.nixlore.dev>
References: <17951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17951/commits/eac69059fca4fa84063630d40f769965fd6567d3
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cppcms/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/cppcms/default.nix

diff --git a/pkgs/development/libraries/cppcms/default.nix b/pkgs/development/libraries/cppcms/default.nix
new file mode 100644
index 000000000000..063d07e35243
--- /dev/null
+++ b/pkgs/development/libraries/cppcms/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, cmake, pcre, zlib, python, openssl }:
+
+stdenv.mkDerivation rec {
+  name = "cppcms";
+  version = "1.0.5";
+
+  src = fetchurl {
+      url = "mirror://sourceforge/cppcms/${name}-${version}.tar.bz2";
+      sha256 = "0r8qyp102sq4lw8xhrjhan0dnslhsmxj4zs9jzlw75yagfbqbdl4";
+  };
+
+  enableParallelBuilding = true;
+
+  buildInputs = [ cmake pcre zlib python openssl ];
+
+  cmakeFlags = [
+    "--no-warn-unused-cli"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "http://cppcms.com";
+    description = "High Performance C++ Web Framework";
+    platforms = platforms.linux ;
+    license = licenses.lgpl3;
+    maintainers = [ maintainers.juliendehos ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c68b35a56f0..a58e09dc993a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7076,6 +7076,8 @@ in
 
   cpp-netlib = callPackage ../development/libraries/cpp-netlib { };
 
+  cppcms = callPackage ../development/libraries/cppcms { };
+
   cppunit = callPackage ../development/libraries/cppunit { };
 
   cpputest = callPackage ../development/libraries/cpputest { };
