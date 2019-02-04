From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fortune: 1.99.1 -> 2.6.2
Date: Mon, 04 Feb 2019 06:38:53 +0000
Message-ID: <55171.patch.1fc4e2cb3909@nixpkgs.nixlore.dev>
In-Reply-To: <55171@nixpkgs.nixlore.dev>
References: <55171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55171/commits/1fc4e2cb3909ecf26a39dd9da3ca328f49d07800
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take suggestions.
---
 pkgs/tools/misc/fortune/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index 018b4efefa83..27574d074121 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -10,30 +10,30 @@ let srcs = {
         sha256 = "62f188a9f1b7ab0e757eb0bc6540d9c0026d75edc7acc1c3cdf7438871d0a94f";
       };
     };
+    version = "2.6.2";
 in
 stdenv.mkDerivation {
-  name = "fortune-mod-2.6.2";
+  name = "fortune-mod-${version}";
 
   src = srcs.fortune;
 
-  sourceRoot = "fortune-mod-fortune-mod-2.6.2/fortune-mod";
+  sourceRoot = "fortune-mod-fortune-mod-${version}/fortune-mod";
 
-  buildInputs = [ cmake recode perl ];
+  nativeBuildInputs = [ cmake perl ];
+
+  buildInputs = [ recode ];
 
   preConfigure = ''
     cp ${srcs.shlomifCommon} cmake/Shlomif_Common.cmake
   '';
 
-  configureScript = ''
-    cmake -DCMAKE_INSTALL_PREFIX=$out .
-  '';
-
   preBuild = ''
     makeFlagsArray=("CC=$CC" "REGEXDEFS=-DHAVE_REGEX_H -DPOSIX_REGEX" "LDFLAGS=")
   '';
 
   postInstall = ''
-    cp $out/games/fortune $out/bin/fortune
+    mv $out/games/fortune $out/bin/fortune
+    rm -r $out/games
   '';
 
   meta = with stdenv.lib; {
