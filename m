From: "Scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] removed installPhase override, mill binary sed patching, added dont flags and unpackPhase override
Date: Tue, 27 Nov 2018 12:51:11 +0000
Message-ID: <51110.patch.7a64c7258ed3@nixpkgs.nixlore.dev>
In-Reply-To: <51110@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110/commits/7a64c7258ed3380ea5494a6bba1994d32b3de6ba
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/mill/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
index 4c4978bb113e..ca9225fbac63 100644
--- a/pkgs/development/tools/build-managers/mill/default.nix
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -10,15 +10,19 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ jre ] ;
 
-  phases = "installPhase";
+  unpackPhase = ''
+    echo "Skipping unpackphase, nothing to unpack"
+  '';
 
+  dontConfigure = true;
+  
+  dontBuild = true;
+    
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
     cp ${src} $out/bin/mill
     chmod +x $out/bin/mill
-    sed -i '0,/java/{s|java|${jre}/bin/java|}' $out/bin/mill
-    sed -i '0,/mill.MillMain/{s|mill.MillMain|mill.MillMain --no-remote-logging|}' $out/bin/mill
     runHook postInstall
   '';
 
