From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassx: 0.4.3 -> 0.4.4
Date: Sun, 20 Dec 2015 21:17:38 +0000
Message-ID: <11850.patch.1253cd926c6e@nixpkgs.nixlore.dev>
In-Reply-To: <11850@nixpkgs.nixlore.dev>
References: <11850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11850/commits/1253cd926c6ee9caa6012c503b1caa72ddba6171
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2015-8359 and CVE-2015-8378. Also switch URL to new download
location.
---
 pkgs/applications/misc/keepassx/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/keepassx/default.nix b/pkgs/applications/misc/keepassx/default.nix
index 02a299922f17..3d078d59be62 100644
--- a/pkgs/applications/misc/keepassx/default.nix
+++ b/pkgs/applications/misc/keepassx/default.nix
@@ -1,11 +1,12 @@
 { stdenv, fetchurl, bzip2, qt4, libX11, xextproto, libXtst }:
 
 stdenv.mkDerivation rec {
-  name = "keepassx-0.4.3";
+  name = "keepassx-${version}";
+  version = "0.4.4";
 
   src = fetchurl {
-    url = "mirror://sourceforge/keepassx/${name}.tar.gz";
-    sha256 = "cd901a0611ce57e62cf6df7eeeb1b690b5232302bdad8626994eb54adcfa1e85";
+    url = "https://www.keepassx.org/releases/${version}/${name}.tar.gz";
+    sha256 = "1i5dq10x28mg7m4c0yacm32xfj4j7imir4ph8x9p0s2ym260c9ry";
   };
 
   configurePhase = ''
