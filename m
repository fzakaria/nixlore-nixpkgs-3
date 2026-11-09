From: "juanqp07" <odioelmando2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nori, nori-cli: format package expressions
Date: Mon, 09 Nov 2026 19:16:52 +0000
Message-ID: <585652.patch.5af768bb008f@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/5af768bb008f520abb99e79271980868ae170358
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191652.FFGzj_8d-ciUuGSn2dFNhRcHHhIijwr3RHU2XNmc8FM@z>

---
 pkgs/by-name/no/nori-cli/package.nix | 84 +++++++++++++++-------------
 pkgs/by-name/no/nori/package.nix     |  9 +--
 2 files changed, 51 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
index 41a3bd84366f..090b48f3e1d6 100644
--- a/pkgs/by-name/no/nori-cli/package.nix
+++ b/pkgs/by-name/no/nori-cli/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, stdenvNoCC
-, fetchurl
-, gnutar
-, gzip
-, buildFHSEnv
-, appimageTools
-, alsa-lib
-, webkitgtk_4_1
-, cacert
-, nix-update-script
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  gnutar,
+  gzip,
+  buildFHSEnv,
+  appimageTools,
+  alsa-lib,
+  webkitgtk_4_1,
+  cacert,
+  nix-update-script,
 }:
 
 let
@@ -25,7 +26,10 @@ let
     inherit version src;
 
     dontUnpack = true;
-    nativeBuildInputs = [ gnutar gzip ];
+    nativeBuildInputs = [
+      gnutar
+      gzip
+    ];
 
     installPhase = ''
       runHook preInstall
@@ -43,34 +47,38 @@ let
 
   fhsDefaults = appimageTools.defaultFhsEnvArgs;
 in
-buildFHSEnv (fhsDefaults // {
-  inherit pname version;
+buildFHSEnv (
+  fhsDefaults
+  // {
+    inherit pname version;
 
-  executableName = "nori-cli";
-  runScript = "${unpacked}/bin/nori-cli";
+    executableName = "nori-cli";
+    runScript = "${unpacked}/bin/nori-cli";
 
-  # The CLI uses CPAL/ALSA for audio and WebKitGTK for provider sign-in.
-  targetPkgs = pkgs:
-    fhsDefaults.targetPkgs pkgs
-    ++ (with pkgs; [
-      alsa-lib
-      webkitgtk_4_1
-    ]);
+    # The CLI uses CPAL/ALSA for audio and WebKitGTK for provider sign-in.
+    targetPkgs =
+      pkgs:
+      fhsDefaults.targetPkgs pkgs
+      ++ ([
+        alsa-lib
+        webkitgtk_4_1
+      ]);
 
-  profile = ''
-    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
-  '';
+    profile = ''
+      export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+    '';
 
-  passthru.updateScript = nix-update-script { };
+    passthru.updateScript = nix-update-script { };
 
-  meta = {
-    maintainers = with lib.maintainers; [ juanqp07 ];
-    description = "Nori terminal music player for Navidrome, Subsonic and YouTube Music";
-    homepage = "https://norifm.com/";
-    changelog = "https://github.com/norifm/nori/releases/tag/v${version}";
-    license = lib.licenses.agpl3Plus;
-    mainProgram = "nori-cli";
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
+    meta = {
+      maintainers = with lib.maintainers; [ juanqp07 ];
+      description = "Nori terminal music player for Navidrome, Subsonic and YouTube Music";
+      homepage = "https://norifm.com/";
+      changelog = "https://github.com/norifm/nori/releases/tag/v${version}";
+      license = lib.licenses.agpl3Plus;
+      mainProgram = "nori-cli";
+      platforms = [ "x86_64-linux" ];
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  }
+)
diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix
index f5580c711153..b373e93a1962 100644
--- a/pkgs/by-name/no/nori/package.nix
+++ b/pkgs/by-name/no/nori/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, appimageTools
-, fetchurl
-, nix-update-script
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  nix-update-script,
 }:
 
 appimageTools.wrapType2 (finalAttrs: {
