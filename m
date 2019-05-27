From: =?utf-8?q?Rauno_V=C3=A4li?= <rauno@oyenetwork.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pixiecore: added correct maintainer and fixed name attribute
Date: Mon, 27 May 2019 11:35:53 +0000
Message-ID: <62113.patch.6ec21ea3d4ed@nixpkgs.nixlore.dev>
In-Reply-To: <62113@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113/commits/6ec21ea3d4ed2985fc686f99d43153793107c8da
X-GitHub-Login: RaunoVV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 5 +++++
 pkgs/tools/networking/pixiecore/default.nix | 6 +++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c9dc8319301c..8f562e953294 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5707,4 +5707,9 @@
     github = "zzamboni";
     name = "Diego Zamboni";
   };
+  raunovv = {
+    email = "rauno@oyenetwork.com";
+    github = "raunovv";
+    name = "Rauno Väli";
+  };
 }
diff --git a/pkgs/tools/networking/pixiecore/default.nix b/pkgs/tools/networking/pixiecore/default.nix
index 195fc45b2e46..57f0cd7d515c 100644
--- a/pkgs/tools/networking/pixiecore/default.nix
+++ b/pkgs/tools/networking/pixiecore/default.nix
@@ -1,7 +1,8 @@
 { stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
 
 buildGoPackage rec {
-  name = "netboot-unstable-${version}";
+  name = "${pname}-${version}";
+  pname = "netboot";
   version = "2019-02-14";
   rev = "01f30467ac8e8f4e3a3c6b6a8642d62a04e97631";
 
@@ -15,12 +16,11 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
-  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
   meta = {
     description = "A tool to manage network booting of machines";
     homepage = "https://github.com/danderson/netboot/tree/master/pixiecore";
     license =  stdenv.lib.licenses.asl20;
-    maintainers = [ "Rauno Väli rauno@oyenetwork.com" ];
+    maintainers = with stdenv.lib.maintainers; [ raunovv ];
     platforms = stdenv.lib.platforms.linux;
   };
 }
