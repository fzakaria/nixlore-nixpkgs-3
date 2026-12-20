From: "qtnihyaku" <362062771+ippyaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] helium-bin: add sourceProvenance and install hooks
Date: Sun, 20 Dec 2026 13:54:41 +0000
Message-ID: <605069.patch.a7239774287f@nixpkgs.nixlore.dev>
In-Reply-To: <605069@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069/commits/a7239774287fac0a3a833154db54ca4e7b963475
X-GitHub-Login: ippyaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220135441.WwJYwaIYh-Sb2Xrt0aA-Ms6bh4u-Er-7kDGVcDHM_6w@z>

---
 pkgs/by-name/he/helium-bin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/he/helium-bin/package.nix b/pkgs/by-name/he/helium-bin/package.nix
index 8b5a7b3f49de..bac4831630cb 100644
--- a/pkgs/by-name/he/helium-bin/package.nix
+++ b/pkgs/by-name/he/helium-bin/package.nix
@@ -87,6 +87,7 @@ stdenv.mkDerivation {
   ];
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/lib/helium-bin $out/share/applications $out/share/icons/hicolor/256x256/apps
 
     cp -r ./* $out/lib/helium-bin/
@@ -97,6 +98,7 @@ stdenv.mkDerivation {
 
     cp helium.desktop $out/share/applications/
     cp product_logo_256.png $out/share/icons/hicolor/256x256/apps/helium.png
+    runHook postInstall
   '';
 
   preFixup = ''
@@ -111,6 +113,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Privacy-first browser without distractions";
     homepage = "https://helium.computer/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = with lib.licenses; [
       gpl3Only
       bsd3
