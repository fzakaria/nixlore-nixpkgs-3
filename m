From: "Christian Richter" <mail@christian-richter.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmymoney: 4.7.2 -> 4.8.0
Date: Wed, 13 Jul 2016 16:03:35 +0000
Message-ID: <16926.patch.b8b5849d14c0@nixpkgs.nixlore.dev>
In-Reply-To: <16926@nixpkgs.nixlore.dev>
References: <16926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16926/commits/b8b5849d14c03d3e9906bede437297978ed01996
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/kmymoney/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
index 8884c78e883d..ad590af3f161 100644
--- a/pkgs/applications/office/kmymoney/default.nix
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -3,11 +3,12 @@
 , doxygen, aqbanking, gwenhywfar }:
 
 stdenv.mkDerivation rec {
-  name = "kmymoney-4.7.2";
+  name = "kmymoney-${version}";
+  version = "4.8.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/kmymoney2/${name}.tar.xz";
-    sha256 = "0g9rakjx7zmw4bf7m5516rrx0n3bl2by3nn24iiz9209yfgw5cmz";
+  url = "mirror://kde/stable/kmymoney/${version}/src/${name}.tar.xz";
+  sha256 = "1hlayhcmdfayma4hchv2bfyg82ry0h74hg4095d959mg19qkb9n2";
   };
 
   cmakeFlags = [
