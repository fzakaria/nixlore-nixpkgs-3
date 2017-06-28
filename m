From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ndn: Address review feedback.
Date: Wed, 28 Jun 2017 07:17:14 +0000
Message-ID: <26923.patch.884593b3c727@nixpkgs.nixlore.dev>
In-Reply-To: <26923@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923/commits/884593b3c72724bea6ad9b03815a0f94b5fcc4d6
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ndn-cxx/default.nix         | 5 +++--
 pkgs/servers/named-data/nfd/default.nix                | 9 ++++++---
 pkgs/tools/networking/named-data/ndn-tools/default.nix | 4 +++-
 pkgs/tools/networking/named-data/repo-ng/default.nix   | 6 ++++--
 4 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/ndn-cxx/default.nix b/pkgs/development/libraries/ndn-cxx/default.nix
index 3fe04514abe1..80a9a2019aa5 100644
--- a/pkgs/development/libraries/ndn-cxx/default.nix
+++ b/pkgs/development/libraries/ndn-cxx/default.nix
@@ -13,8 +13,9 @@ stdenv.mkDerivation {
     sha256 = "06q4bsl63bn5h9csdyz883qpak67511w5d7xl3z5364pmjfwvji2";
   };
 
-  nativeBuildInputs = [ pkgconfig wafHook ];
-  buildInputs = [ openssl doxygen boost sqlite python pythonPackages.sphinx];
+  nativeBuildInputs = [ pkgconfig wafHook doxygen python pythonPackages.sphinx ];
+  buildInputs = [ openssl boost sqlite ];
+
   wafConfigureFlags = [
     "--with-openssl=${openssl.dev}"
     "--boost-includes=${boost.dev}/include"
diff --git a/pkgs/servers/named-data/nfd/default.nix b/pkgs/servers/named-data/nfd/default.nix
index 4d9f5e571e9f..e6611b4f3d19 100644
--- a/pkgs/servers/named-data/nfd/default.nix
+++ b/pkgs/servers/named-data/nfd/default.nix
@@ -11,9 +11,12 @@ stdenv.mkDerivation {
     rev = "NFD-${version}";
     sha256 = "0y86x9h6wk2n9cfxgnmm0h89kjdv01i7pbf189354yc2ylndmbgh";
   };
-  buildInputs = [ wafHook
-                  libpcap doxygen boost pkgconfig python pythonPackages.sphinx
-                  openssl ndn-cxx ];
+
+  nativeBuildInputs = [
+    wafHook doxygen pkgconfig python pythonPackages.sphinx
+  ];
+  buildInputs = [ libpcap boost openssl ndn-cxx ];
+
   wafConfigureFlags = [
      "--boost-includes=${boost.dev}/include"
      "--boost-libs=${boost.out}/lib"
diff --git a/pkgs/tools/networking/named-data/ndn-tools/default.nix b/pkgs/tools/networking/named-data/ndn-tools/default.nix
index b79cbf1154d7..8ac3ad436de5 100644
--- a/pkgs/tools/networking/named-data/ndn-tools/default.nix
+++ b/pkgs/tools/networking/named-data/ndn-tools/default.nix
@@ -12,7 +12,9 @@ in stdenv.mkDerivation {
     sha256 = "1sjhyhc9ww38vyf3qmjzh5c4c0jc43ypzjmpqwsbq8y5zzln0gfx";
   };
 
-  buildInputs = [ wafHook libpcap openssl boost pkgconfig python pythonPackages.sphinx git ndn-cxx ];
+  nativeBuildInputs = [ wafHook pkgconfig python pythonPackages.sphinx ];
+  buildInputs = [ libpcap openssl boost ndn-cxx ];
+
   wafConfigureFlags = [
     "--boost-includes=${boost.dev}/include"
     "--boost-libs=${boost.out}/lib"
diff --git a/pkgs/tools/networking/named-data/repo-ng/default.nix b/pkgs/tools/networking/named-data/repo-ng/default.nix
index 78cf883a5fbe..40431bbd7ea4 100644
--- a/pkgs/tools/networking/named-data/repo-ng/default.nix
+++ b/pkgs/tools/networking/named-data/repo-ng/default.nix
@@ -11,8 +11,10 @@ stdenv.mkDerivation {
     rev = "3c843162f812ea22972d82fe7a834fac3f3ae2d5";
     sha256 = "0pdinvq3cf458bmm2mxdlidrmmr38in1563ra8q0ch3wp45va2di";
   };
-  buildInputs = [ wafHook libpcap openssl doxygen boost sqlite pkgconfig
-                  python pythonPackages.sphinx ndn-cxx ];
+
+  nativeBuildInputs = [ wafHook doxygen pkgconfig python pythonPackages.sphinx ];
+  buildInputs = [ libpcap openssl boost sqlite ndn-cxx ];
+
   wafConfigureFlags = [
     "--boost-includes=${boost.dev}/include"
     "--boost-libs=${boost.out}/lib"
