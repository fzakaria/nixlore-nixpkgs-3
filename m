From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/29] felix-remoteshell: 1.0.4 -> 1.1.2
Date: Fri, 04 Nov 2016 02:11:45 +0000
Message-ID: <20142.patch.67f5e76030a9@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/67f5e76030a9ac6eaa566e8e6fbfba0824d4db0f
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/felix/remoteshell.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/felix/remoteshell.nix b/pkgs/servers/felix/remoteshell.nix
index 6e8089d32e97..3ac3c98718f7 100644
--- a/pkgs/servers/felix/remoteshell.nix
+++ b/pkgs/servers/felix/remoteshell.nix
@@ -1,14 +1,15 @@
 {stdenv, fetchurl}:
 
 stdenv.mkDerivation rec {
-  name = "apache-felix-remoteshell-bundle-1.0.4";
+  version = "1.1.2";
+  name = "apache-felix-remoteshell-bundle-${version}";
   src = fetchurl {
-    url = http://apache.proserve.nl/felix/org.apache.felix.shell.remote-1.0.4.jar;
-    sha256 = "1bgahzs9nnnvfr0yyh9s0r6h1zp2ls6533377rp8r1qk2a4s1gzb";
+    url = "http://apache.proserve.nl/felix/org.apache.felix.shell.remote-${version}.jar";
+    sha256 = "147zw5ppn98wfl3pr32isyb267xm3gwsvdfdvjr33m9g2v1z69aq";
   };
-  buildCommand = 
+  buildCommand =
   ''
     mkdir -p $out/bundle
-    cp ${src} $out/bundle/org.apache.felix.shell.remote-1.0.4.jar
+    cp ${src} $out/bundle/org.apache.felix.shell.remote-${version}.jar
   '';
 }
