From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup
Date: Wed, 13 Mar 2019 11:19:14 +0000
Message-ID: <57573.patch.26e8b98b1bc3@nixpkgs.nixlore.dev>
In-Reply-To: <57573@nixpkgs.nixlore.dev>
References: <57573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57573/commits/26e8b98b1bc35143201f065f960edc9343366ee6
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/drawpile/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
index 4e0ccae804f6..6c354ebe37dc 100644
--- a/pkgs/applications/graphics/drawpile/default.nix
+++ b/pkgs/applications/graphics/drawpile/default.nix
@@ -60,10 +60,12 @@ let
 in stdenv.mkDerivation rec {
   name = "drawpile-${version}";
   version = "2.1.6";
+
   src = fetchurl {
     url = "https://drawpile.net/files/src/drawpile-${version}.tar.gz";
     sha256 = "0vwsdvphigrq1daiazi411qflahlvgx8x8ssp581bng2lbq1vrbd";
   };
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
@@ -73,15 +75,13 @@ in stdenv.mkDerivation rec {
     optionals buildClient      clientDeps ++
     optionals buildServer      serverDeps ++
     optionals enableKisTablet  kisDeps    ;
-  configurePhase = ''
-    cmake . \
-      ${optionalString (!buildClient    )  "-DCLIENT=off"   } \
-      ${optionalString (!buildServer    )  "-DSERVER=off"   } \
-      ${optionalString (!buildServerGui )  "-DSERVERGUI=off"} \
-      ${optionalString ( buildExtraTools)  "-DTOOLS=on"     } \
-      ${optionalString ( enableKisTablet)  "-DKIS_TABLET=on"} \
-      -DCMAKE_INSTALL_PREFIX=$out
-  '';
+
+  cmakeFlags =
+    optional (!buildClient    )  "-DCLIENT=off" ++
+    optional (!buildServer    )  "-DSERVER=off" ++
+    optional (!buildServerGui )  "-DSERVERGUI=off" ++
+    optional ( buildExtraTools)  "-DTOOLS=on" ++
+    optional ( enableKisTablet)  "-DKIS_TABLET=on";
 
   meta = {
     description = "A collaborative drawing program that allows multiple users to sketch on the same canvas simultaneously";
