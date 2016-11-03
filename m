From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] styx: 0.2.0 -> 0.3.1
Date: Thu, 03 Nov 2016 02:02:57 +0000
Message-ID: <20118.patch.56f246b5d730@nixpkgs.nixlore.dev>
In-Reply-To: <20118@nixpkgs.nixlore.dev>
References: <20118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20118/commits/56f246b5d7307d2bb5e9a3a1417047fef491879b
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/styx/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/styx/default.nix b/pkgs/applications/misc/styx/default.nix
index 29d7067e2355..aa1c1deebd62 100644
--- a/pkgs/applications/misc/styx/default.nix
+++ b/pkgs/applications/misc/styx/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name    = "styx-${version}";
-  version = "0.2.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner  = "styx-static";
     repo   = "styx";
     rev    = "v${version}";
-    sha256 = "1bcd0ss628mhchrl85fy6acxcxqvm1d3qywfaxhikahl1r7inpwg";
+    sha256 = "0wyibdyi4ld0kfhng5ldb2rlgjrci014fahxn7nnchlg7dvcc5ni";
   };
 
   server = caddy.bin;
@@ -19,13 +19,14 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir $out
-    install -D -m 777 $sourceRoot/styx.sh $out/bin/styx
+    install -D -m 777 styx.sh $out/bin/styx
 
     mkdir -p $out/share/styx
-    cp -r $sourceRoot/sample $out/share/styx
+    cp -r lib $out/share/styx
+    cp -r scaffold $out/share/styx
 
     mkdir -p $out/share/doc/styx
-    asciidoctor $sourceRoot/doc/manual.doc -o $out/share/doc/styx/index.html
+    asciidoctor doc/manual.adoc -o $out/share/doc/styx/index.html
 
     substituteAllInPlace $out/bin/styx
     substituteAllInPlace $out/share/doc/styx/index.html
