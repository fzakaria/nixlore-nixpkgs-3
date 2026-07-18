From: "SomeDev" <oleg.szew@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wordhunter: 1.0.6 -> 1.1.0
Date: Sat, 18 Jul 2026 15:01:50 +0000
Message-ID: <543250.patch.8a67499a3911@nixpkgs.nixlore.dev>
In-Reply-To: <543250@nixpkgs.nixlore.dev>
References: <543250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543250/commits/8a67499a39112886e0bdbe1ee840ee6a4e279ca7
X-GitHub-Login: Ironship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260718150150.1UCsSgglx341p9PK86sA_IkJJ7ARmVgD-cpDmBhzyd0@z>

Word Hunter stopped bundling Syncthing after 1.0.6, so the postExtract that
deleted the bundled binary now fails outright and the external syncthing
wiring has nothing to serve. The AppStream launchable has pointed at
com.wordhunter.app.desktop since 1.0.7, so that --replace-fail matched
nothing either.
---
 pkgs/by-name/wo/wordhunter/package.nix | 34 +++-----------------------
 1 file changed, 4 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/wo/wordhunter/package.nix b/pkgs/by-name/wo/wordhunter/package.nix
index ce773c9773d7..a055dfdfbf55 100644
--- a/pkgs/by-name/wo/wordhunter/package.nix
+++ b/pkgs/by-name/wo/wordhunter/package.nix
@@ -2,41 +2,24 @@
   appimageTools,
   fetchurl,
   lib,
-  syncthing,
 }:
 
 let
   pname = "wordhunter";
-  version = "1.0.6";
+  version = "1.1.0";
 
   src = fetchurl {
     url = "https://github.com/Ironship/WordHunter/releases/download/WordHunter${version}/WordHunter-${version}-x86_64.AppImage";
-    hash = "sha256-ARlLOghVz9THbmeXe0vS60qiM8OTy9rxe3qam9AJ2z8=";
+    hash = "sha256-e+dduzoxYahFHKitLcEWGSHA7XkagQj0iGl4HuLKMCI=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-
-    postExtract = ''
-      rm "$out/usr/bin/syncthing"
-      test ! -e "$out/usr/bin/syncthing"
-    '';
-  };
-
-  syncthingExecutable = lib.getExe syncthing;
-  wrapperProfile = ''
-    export WORDHUNTER_SYNCTHING="${syncthingExecutable}"
-  '';
+  appimageContents = appimageTools.extract { inherit pname version src; };
 in
 (appimageTools.wrapAppImage {
   inherit pname version;
 
   src = appimageContents;
 
-  extraPkgs = _pkgs: [ syncthing ];
-
-  profile = wrapperProfile;
-
   extraInstallCommands = ''
     install -m 444 -D \
       "${appimageContents}/usr/share/applications/Word Hunter.desktop" \
@@ -50,22 +33,13 @@ in
       "${appimageContents}/usr/share/metainfo/com.wordhunter.app.metainfo.xml" \
       "$out/share/metainfo/com.wordhunter.app.metainfo.xml"
     substituteInPlace "$out/share/metainfo/com.wordhunter.app.metainfo.xml" \
-      --replace-fail \
-        '<launchable type="desktop-id">Word Hunter.desktop</launchable>' \
-        '<launchable type="desktop-id">com.wordhunter.app.desktop</launchable>' \
       --replace-fail \
         '<binary>word-hunter-rustified</binary>' \
         '<binary>wordhunter</binary>'
   '';
 
   passthru = {
-    inherit
-      appimageContents
-      src
-      syncthingExecutable
-      wrapperProfile
-      ;
-    systemSyncthing = syncthing;
+    inherit appimageContents src;
   };
 
   meta = {
