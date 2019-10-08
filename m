From: "Carlos Fernandez Sanz" <carlos@ccextractor.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update default.nix
Date: Tue, 08 Oct 2019 01:15:27 +0000
Message-ID: <70692.patch.ec6246462fd7@nixpkgs.nixlore.dev>
In-Reply-To: <70692@nixpkgs.nixlore.dev>
References: <70692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692/commits/ec6246462fd74511f2b7d308ed307b22543ff8f3
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

made changes recommended by @jonringer
---
 pkgs/development/libraries/libvmaf/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
index 5d81e602443c..444d6ed654b7 100644
--- a/pkgs/development/libraries/libvmaf/default.nix
+++ b/pkgs/development/libraries/libvmaf/default.nix
@@ -1,11 +1,13 @@
 { stdenv, fetchurl, autoconf, automake, intltool, libtool, pkgconfig }:
 
 stdenv.mkDerivation rec {
-  name = "libvmaf";
+  pname = "libvmaf";
   version = "1.3.15";
 
-  src = fetchurl {
-    url="https://github.com/Netflix/vmaf/archive/v1.3.15.tar.gz";
+  src = fetchFromGitHub {
+    owner = "netflix";
+    repo = "vmaf";
+    rev = "v${version}";
     sha256="13ajbcidngjvgl0rr7l0mb43h651p5pqj3d1linrfk9c222b9fs3";
   };
 
