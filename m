From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassx2: 2.0beta2 -> 2.0
Date: Sun, 20 Dec 2015 21:52:59 +0000
Message-ID: <11851.patch.6742104cbe4e@nixpkgs.nixlore.dev>
In-Reply-To: <11851@nixpkgs.nixlore.dev>
References: <11851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11851/commits/6742104cbe4e4e5848ebf6f7614c46f9510fbcfc
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switch to official download URL.
---
 pkgs/applications/misc/keepassx/2.0.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/keepassx/2.0.nix b/pkgs/applications/misc/keepassx/2.0.nix
index acdd91aaf68a..aeccb874cb68 100644
--- a/pkgs/applications/misc/keepassx/2.0.nix
+++ b/pkgs/applications/misc/keepassx/2.0.nix
@@ -1,10 +1,12 @@
 { stdenv, fetchurl, cmake, libgcrypt, qt4, xorg, ... }:
 
-stdenv.mkDerivation {
-  name = "keepassx2-2.0beta2";
+stdenv.mkDerivation rec {
+  name = "keepassx2-${version}";
+  version = "2.0";
+
   src = fetchurl {
-    url = "https://github.com/keepassx/keepassx/archive/2.0-beta2.tar.gz";
-    sha256 = "0ljf9ws3wh62zd0gyb0vk2qw6pqsmxrlybrfs5mqahf44q92ca2q";
+    url = "https://www.keepassx.org/releases/${version}/keepassx-${version}.tar.gz";
+    sha256 = "1ri2r1sldc62hbg74m4pmci0nrjwvv38rqhyzhyjin247an0zd0f";
   };
 
   buildInputs = [ cmake libgcrypt qt4 xorg.libXtst ];
