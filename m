From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] widevine: 4.10.1196.0 -> 4.10.1582.1
Date: Tue, 29 Oct 2019 01:06:50 +0000
Message-ID: <72207.patch.955dfa326ce4@nixpkgs.nixlore.dev>
In-Reply-To: <72207@nixpkgs.nixlore.dev>
References: <72207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72207/commits/955dfa326ce4acb6e727ca45e0ae412a14b442f6
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/vivaldi/widevine.nix       | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/widevine.nix b/pkgs/applications/networking/browsers/vivaldi/widevine.nix
index 756a655eddf7..6e807aac5df6 100644
--- a/pkgs/applications/networking/browsers/vivaldi/widevine.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/widevine.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   name = "widevine";
-  version = "4.10.1196.0";
+  version = "4.10.1582.1";
 
   src = fetchurl {
     url = "https://dl.google.com/widevine-cdm/${version}-linux-x64.zip";
-    sha256 = "01c7nr7d2xs718jymicbk4ipzfx6q253109qv3lk4lryrrhvw14y";
+    sha256 = "0l743f2yyaq1vvc3iicajgnfpjxjsfvjcqvanndbxs23skgjcv6r";
   };
 
   buildInputs = [ unzip ];
@@ -17,12 +17,10 @@ stdenv.mkDerivation rec {
     unzip $src
   '';
 
-  installPhase = let
-    installDir = "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64";
-  in ''
-    install -vD libwidevinecdm.so ${installDir}/libwidevinecdm.so
-    install -vD manifest.json ${installDir}/manifest.json
-    install -vD LICENSE.txt ${installDir}/LICENSE.txt
+  installPhase = ''
+    install -vD manifest.json $out/share/google/chrome/WidevineCdm/manifest.json
+    install -vD LICENSE.txt $out/share/google/chrome/WidevineCdm/LICENSE.txt
+    install -vD libwidevinecdm.so $out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so
   '';
 
   meta = with stdenv.lib; {
