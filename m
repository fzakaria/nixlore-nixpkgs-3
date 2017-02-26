From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] metricbeat: 5.2.1 -> 5.2.2, build from source
Date: Sun, 26 Feb 2017 20:54:06 +0000
Message-ID: <23227.patch.4d08d1aa8f44@nixpkgs.nixlore.dev>
In-Reply-To: <23227@nixpkgs.nixlore.dev>
References: <23227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23227/commits/4d08d1aa8f44876b3c068384c5b03332aa134a29
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/logging/metricbeat/default.nix | 36 +++++++++---------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/pkgs/misc/logging/metricbeat/default.nix b/pkgs/misc/logging/metricbeat/default.nix
index c925dee7da97..fcb2376a93d7 100644
--- a/pkgs/misc/logging/metricbeat/default.nix
+++ b/pkgs/misc/logging/metricbeat/default.nix
@@ -1,33 +1,25 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchFromGitHub, buildGoPackage }:
 
-stdenv.mkDerivation rec {
+buildGoPackage rec {
   name = "metricbeat-${version}";
-  version = "5.2.1";
+  version = "5.2.2";
 
-  src = fetchurl {
-    url = "https://artifacts.elastic.co/downloads/beats/metricbeat/${name}-linux-x86_64.tar.gz";
-    sha256 = "0shpyqgrqiiqv9anipqms1xy0wn5n2m11fvicdzr3x1v3jygm1ds";
+  src = fetchFromGitHub {
+    owner = "elastic";
+    repo = "beats";
+    rev = "v${version}";
+    sha256 = "19hkq19xpi3c9y5g1yq77sm2d5vzybn6mxxf0s5l6sw4l98aak5q";
   };
 
-  # statically linked binary, no need to build anything
-  dontBuild = true;
-  doCheck = false;
+  goPackagePath = "github.com/elastic/beats";
 
-  # need to patch interpreter to be able to run on NixOS
-  patchPhase = ''
-    patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) metricbeat
-  '';
+  subPackages = [ "metricbeat" ];
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp metricbeat $out/bin/
-  '';
-
-  meta = {
+  meta = with stdenv.lib; {
     description = "Lightweight shipper for metrics";
     homepage = https://www.elastic.co/products/beats;
-    license = stdenv.lib.licenses.asl20;
-    maintainers = [ stdenv.lib.maintainers.fadenb ];
-    platforms = [ "x86_64-linux" ];
+    license = licenses.asl20;
+    maintainers = [ maintainers.fadenb ];
+    platforms = platforms.linux;
   };
 }
