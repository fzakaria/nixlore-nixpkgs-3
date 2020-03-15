From: "Ingolf Wagner" <contact@ingolf-wagner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio3: 3.1.2 -> 3.1.3
Date: Sun, 15 Mar 2020 06:20:53 +0000
Message-ID: <82635.patch.1b534db1f18a@nixpkgs.nixlore.dev>
In-Reply-To: <82635@nixpkgs.nixlore.dev>
References: <82635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82635/commits/1b534db1f18a8a05b5098ef28e7bdab4ceff2500
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bitwig-studio/bitwig-studio3.nix       | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
index 64ee40e038ce..25fa1a9dc853 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
@@ -1,17 +1,16 @@
-{ fetchurl, bitwig-studio1, pulseaudio, xorg }:
+{ stdenv, fetchurl, bitwig-studio2, xorg, ... }:
 
-bitwig-studio1.overrideAttrs (oldAttrs: rec {
+bitwig-studio2.overrideAttrs (oldAttrs: rec {
   name = "bitwig-studio-${version}";
-  version = "3.1.2";
+  version = "3.1.3";
 
   src = fetchurl {
-    url = "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
-    sha256 = "07djn52lz43ls6fa4k1ncz3m1nc5zv2j93hwyavnr66r0hlqy7l9";
+    url =
+      "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
+    sha256 = "11z5flmp55ywgxyccj3pzhijhaggi42i2pvacg88kcpj0cin57vl";
   };
 
-  buildInputs = oldAttrs.buildInputs ++ [ xorg.libXtst ];
-
-  runtimeDependencies = [ pulseaudio ];
+  buildInputs = bitwig-studio2.buildInputs ++ [ xorg.libXtst ];
 
   installPhase = ''
     ${oldAttrs.installPhase}
@@ -20,4 +19,5 @@ bitwig-studio1.overrideAttrs (oldAttrs: rec {
     rm -f $out/libexec/lib/jre
     cp -r opt/bitwig-studio/lib/jre $out/libexec/lib
   '';
+
 })
