From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] packetbeat: 5.2.1 -> 5.2.2, build from source
Date: Sun, 26 Feb 2017 20:54:07 +0000
Message-ID: <23227.patch.10239a084f2e@nixpkgs.nixlore.dev>
In-Reply-To: <23227@nixpkgs.nixlore.dev>
References: <23227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23227/commits/10239a084f2eaf63d63228dd7d3e4473c3489dfb
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/logging/packetbeat/default.nix | 44 +++++++++++-------------
 1 file changed, 21 insertions(+), 23 deletions(-)

diff --git a/pkgs/misc/logging/packetbeat/default.nix b/pkgs/misc/logging/packetbeat/default.nix
index bc871a4e278e..d4445bec9980 100644
--- a/pkgs/misc/logging/packetbeat/default.nix
+++ b/pkgs/misc/logging/packetbeat/default.nix
@@ -1,38 +1,36 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchFromGitHub, buildGoPackage, libpcap }:
 
-stdenv.mkDerivation rec {
+buildGoPackage rec {
   name = "packetbeat-${version}";
-  version = "5.2.1";
+  version = "5.2.2";
 
-  src = fetchurl {
-    url = "https://artifacts.elastic.co/downloads/beats/packetbeat/${name}-linux-x86_64.tar.gz";
-    sha256 = "14ff466ban8pfsw750r8jkz1brczfrbcrwfhqvi5i8smfg56m9rl";
+  src = fetchFromGitHub {
+    owner = "elastic";
+    repo = "beats";
+    rev = "v${version}";
+    sha256 = "19hkq19xpi3c9y5g1yq77sm2d5vzybn6mxxf0s5l6sw4l98aak5q";
   };
 
-  dontBuild = true;
-  doCheck = false;
+  goPackagePath = "github.com/elastic/beats";
 
-  # need to patch interpreter to be able to run on NixOS
-  patchPhase = ''
-    patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) packetbeat
-  '';
+  subPackages = [ "packetbeat" ];
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp packetbeat $out/bin/
-  '';
+  buildInputs = [ libpcap ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Network packet analyzer that ships data to Elasticsearch";
     longDescription = ''
-      Packetbeat is an open source network packet analyzer that ships the data to Elasticsearch.
+      Packetbeat is an open source network packet analyzer that ships the
+      data to Elasticsearch.
 
-      Think of it like a distributed real-time Wireshark with a lot more analytics features.
-      The Packetbeat shippers sniff the traffic between your application processes, parse on the fly protocols like HTTP, MySQL, PostgreSQL, Redis or Thrift and correlate the messages into transactions.
+      Think of it like a distributed real-time Wireshark with a lot more
+      analytics features. The Packetbeat shippers sniff the traffic between
+      your application processes, parse on the fly protocols like HTTP, MySQL,
+      PostgreSQL, Redis or Thrift and correlate the messages into transactions.
     '';
     homepage = https://www.elastic.co/products/beats;
-    license = stdenv.lib.licenses.asl20;
-    maintainers = [ stdenv.lib.maintainers.fadenb ];
-    platforms = [ "x86_64-linux" ];
+    license = licenses.asl20;
+    maintainers = [ maintainers.fadenb ];
+    platforms = platforms.linux;
   };
 }
