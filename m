From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] twmn: fix name (use date) and update pkg
Date: Fri, 20 Feb 2015 19:20:35 +0000
Message-ID: <6480.patch.6cd330b3e703@nixpkgs.nixlore.dev>
In-Reply-To: <6480@nixpkgs.nixlore.dev>
References: <6480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6480/commits/6cd330b3e7034ad99d9d0930249362677d7f7009
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/twmn/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/twmn/default.nix b/pkgs/applications/misc/twmn/default.nix
index 65c2ccb5ff0b..c8a48eb3f650 100644
--- a/pkgs/applications/misc/twmn/default.nix
+++ b/pkgs/applications/misc/twmn/default.nix
@@ -1,19 +1,20 @@
-{ fetchurl, stdenv, fetchgit, qt4, pkgconfig, boost, dbus }:
+{ fetchurl, stdenv, fetchgit, qt5, pkgconfig, boost }:
 
 stdenv.mkDerivation rec {
-  rev = "9f52882688ba03d7aaab2e3fd83cb05cfbf1a374";
-  name = "twmn-${rev}";
+  name = "twmn-git-2014-09-23";
 
   src = fetchgit {
-    inherit rev;
     url = "https://github.com/sboli/twmn.git";
-    sha256 = "1jd2y0ydcpjdmjbx77lw35710sqfwbgyrnpv66mi3gwvrbyiwpf3";
+    rev = "9492a47e25547e602dd57efd807033677c90b150";
+    sha256 = "9c91e9d3d6d7f9d90d34da6f1a4b9f3dee65605c1e43729417d6921c54dded6b";
   };
 
-  buildInputs = [ qt4 pkgconfig boost ];
-  propagatedBuildInputs = [ dbus ];
+  buildInputs = [ qt5 pkgconfig boost ];
 
-  configurePhase = "qmake";
+  configurePhase = ''
+    sed -i s/-Werror// twmnd/twmnd.pro
+    qmake
+  '';
 
   installPhase = ''
     mkdir -p "$out/bin"
