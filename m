From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/50] gnuradio.plugins.limesdr: use appropriate src for gnuradio version
Date: Sun, 05 Apr 2020 21:49:26 +0000
Message-ID: <84401.patch.71db83c38eb7@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/71db83c38eb7486f915a32ba1d9adef20c3712d0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/plugins/limesdr.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/limesdr.nix b/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
index a86eced6cdc1..c58a9587fa76 100644
--- a/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/limesdr.nix
@@ -13,7 +13,12 @@
 assert pythonSupport -> python != null && swig != null;
 
 let
-  version = "2.0.0";
+  version = if gnuradio.branch == "3.7" then "2.0.0" else "3.0.1";
+  src_hash = if gnuradio.branch == "3.7" then
+   "0ldqvfwl0gil89l9s31fjf9d7ki0dk572i8vna336igfaz348ypq"
+  else # if gnuradio.branch == "3.8" then
+   "1m9kdxvcnw8j7lm3dysccrc90l23kgv2fnawbf4bxjil6pqkxyvx"
+  ;
 
 in stdenv.mkDerivation {
   pname = "gr-limesdr";
@@ -23,7 +28,7 @@ in stdenv.mkDerivation {
     owner = "myriadrf";
     repo = "gr-limesdr";
     rev = "v${version}";
-    sha256 = "0ldqvfwl0gil89l9s31fjf9d7ki0dk572i8vna336igfaz348ypq";
+    sha256 = src_hash;
   };
 
   nativeBuildInputs = [
