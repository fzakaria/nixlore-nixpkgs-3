From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] filebeat: 5.2.1 -> 5.2.2, build from source
Date: Sun, 26 Feb 2017 20:54:04 +0000
Message-ID: <23227.patch.a0d087b6fe8c@nixpkgs.nixlore.dev>
In-Reply-To: <23227@nixpkgs.nixlore.dev>
References: <23227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23227/commits/a0d087b6fe8cf366a5b44a803f25ec350af21d97
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/logging/filebeat/default.nix | 31 ++++++++++++--------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/misc/logging/filebeat/default.nix b/pkgs/misc/logging/filebeat/default.nix
index 94d3c0d849f5..c33f34c6dc4d 100644
--- a/pkgs/misc/logging/filebeat/default.nix
+++ b/pkgs/misc/logging/filebeat/default.nix
@@ -1,28 +1,25 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchFromGitHub, buildGoPackage }:
 
-stdenv.mkDerivation rec {
+buildGoPackage rec {
   name = "filebeat-${version}";
-  version = "5.2.1";
+  version = "5.2.2";
 
-  src = fetchurl {
-    url = "https://artifacts.elastic.co/downloads/beats/filebeat/${name}-linux-x86_64.tar.gz";
-    sha256 = "0kwkd3n6jmd0mwbvk2dng8843mxyq4mfvlm3hc8d1vd2m1m9wlhi";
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
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp filebeat $out/bin/
-  '';
+  subPackages = [ "filebeat" ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Lightweight shipper for logfiles";
     homepage = https://www.elastic.co/products/beats;
-    license = stdenv.lib.licenses.asl20;
-    maintainers = [ stdenv.lib.maintainers.fadenb ];
-    platforms = [ "x86_64-linux" ];
+    license = licenses.asl20;
+    maintainers = [ maintainers.fadenb ];
+    platforms = platforms.linux;
   };
 }
