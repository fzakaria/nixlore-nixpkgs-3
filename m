From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dyalog: use structuredAttrs, stricDeps and more bash variables
Date: Tue, 22 Dec 2026 14:40:09 +0000
Message-ID: <605996.patch.074a8f2fd90b@nixpkgs.nixlore.dev>
In-Reply-To: <605996@nixpkgs.nixlore.dev>
References: <605996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605996/commits/074a8f2fd90b1f8be840c348d840ef42fbea64c0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dyalog/package.nix | 82 +++++++++++++++++-------------
 1 file changed, 48 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index bcc427a57eaf..af96cb236d7a 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -9,6 +9,8 @@
   autoPatchelfHook,
   dpkg,
   makeWrapper,
+
+  bashNonInteractive,
   ncurses5,
 
   dotnetCorePackages,
@@ -31,9 +33,6 @@
 }:
 
 let
-  dyalogHome = "$out/lib/dyalog";
-
-  makeWrapperArgs = lib.optional dotnetSupport "--set DOTNET_ROOT ${dotnetCorePackages.sdk_8_0-source}/share/dotnet";
 
   licenseUrl = "https://www.dyalog.com/uploads/documents/dyalog-software-licence-agreement.pdf";
 
@@ -62,6 +61,9 @@ stdenv.mkDerivation (finalAttrs: {
   version = "20.0.53963";
   shortVersion = lib.versions.majorMinor finalAttrs.version;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   passthru.sources =
     let
       fetchArtifact =
@@ -108,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # For dyalogscript shebang
     (lib.getLib stdenv.cc.cc) # Used by Conga and .NET Bridge
     ncurses5 # Used by the dyalog binary to correctly display in the terminal
   ]
@@ -121,55 +124,63 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional sqaplSupport unixodbc;
 
+  makeWrapperArgs = lib.optionals dotnetSupport [
+    "--set"
+    "DOTNET_ROOT"
+    "${dotnetCorePackages.sdk_8_0-source}/share/dotnet"
+  ];
+
   # See which files are not really important: `https://github.com/Dyalog/DyalogDocker/blob/master/rmfiles.sh`
   installPhase = ''
     runHook preInstall
 
-    mkdir -p ${dyalogHome}
-    cp -r aplfmt aplkeys apltrans Experimental fonts Library PublicCACerts SALT StartupSession ${dyalogHome}
-    cp aplkeys.sh default.dse dyalog dyalogc dyalog.rt dyalog.dcfg.template dyalog.ver.dcfg.template languagebar.json mapl StartupSession.aplf ${dyalogHome}
+    dyalogHome="$out/lib/dyalog";
+
+    mkdir -p "$dyalogHome"
+    cp -r aplfmt aplkeys apltrans Experimental fonts Library PublicCACerts SALT StartupSession "$dyalogHome"
+    cp aplkeys.sh default.dse dyalog dyalogc dyalog.rt dyalog.dcfg.template dyalog.ver.dcfg.template languagebar.json mapl StartupSession.aplf "$dyalogHome"
 
-    mkdir ${dyalogHome}/lib
-    cp lib/{conga36_64.so,dyalog64.so,libconga36ssl64.so} ${dyalogHome}/lib
+    mkdir "$dyalogHome/lib"
+    cp lib/{conga36_64.so,dyalog64.so,libconga36ssl64.so} "$dyalogHome/lib"
 
     # Only keep the most useful workspaces
-    mkdir ${dyalogHome}/ws
-    cp ws/{conga,dfns,isolate,loaddata,salt,sharpplot,util}.dws ${dyalogHome}/ws
+    mkdir "$dyalogHome/ws"
+    cp ws/{conga,dfns,isolate,loaddata,salt,sharpplot,util}.dws "$dyalogHome/ws"
   ''
   + lib.optionalString dotnetSupport ''
-    cp libnethost.so Dyalog.Net.Bridge.* Lokad.ILPack.dll ${dyalogHome}
+    cp libnethost.so Dyalog.Net.Bridge.* Lokad.ILPack.dll "$dyalogHome"
   ''
   + lib.optionalString htmlRendererSupport ''
-    cp -r locales ${dyalogHome}
-    cp libcef.so libEGL.so libGLESv2.so libvk_swiftshader.so libvulkan.so.1 ${dyalogHome}
-    cp chrome-sandbox icudtl.dat v8_context_snapshot.bin vk_swiftshader_icd.json *.pak ${dyalogHome}
-    cp lib/htmlrenderer.so ${dyalogHome}/lib
+    cp -r locales "$dyalogHome"
+    cp libcef.so libEGL.so libGLESv2.so libvk_swiftshader.so libvulkan.so.1 "$dyalogHome"
+    cp chrome-sandbox icudtl.dat v8_context_snapshot.bin vk_swiftshader_icd.json *.pak "$dyalogHome"
+    cp lib/htmlrenderer.so "$dyalogHome/lib"
   ''
   + lib.optionalString sqaplSupport ''
-    cp lib/cxdya66u64u.so ${dyalogHome}/lib
-    cp ws/sqapl.dws ${dyalogHome}/ws
-    cp odbc.ini.sample sqapl.err sqapl.ini ${dyalogHome}
+    cp lib/cxdya66u64u.so "$dyalogHome/lib"
+    cp ws/sqapl.dws "$dyalogHome/ws"
+    cp odbc.ini.sample sqapl.err sqapl.ini "$dyalogHome"
   ''
   + lib.optionalString zeroFootprintRideSupport ''
-    cp -r RIDEapp ${dyalogHome}
+    cp -r RIDEapp "$dyalogHome"
   ''
   + lib.optionalString enableDocs ''
-    mkdir -p $doc/share/doc/dyalog
-    cp -r help/* $doc/share/doc/dyalog
-    ln -s $doc/share/doc/dyalog ${dyalogHome}/help
+    mkdir -p "$doc/share/doc/dyalog"
+    cp -r help/* "$doc/share/doc/dyalog"
+    ln -s "$doc/share/doc/dyalog" "$dyalogHome/help"
   ''
   + ''
-    install -Dm644 dyalog.svg -t $out/share/icons/hicolor/scalable/apps
-    install -Dm644 dyalog.desktop -t $out/share/applications
+    install -Dm644 dyalog.svg -t "$out/share/icons/hicolor/scalable/apps"
+    install -Dm644 dyalog.desktop -t "$out/share/applications"
 
     for exec in "dyalog" "mapl"; do
-        makeWrapper ${dyalogHome}/$exec $out/bin/$exec ${toString makeWrapperArgs}
+      makeWrapper "$dyalogHome/$exec" "$out/bin/$exec" "''${makeWrapperArgs[@]}"
     done
 
-    install -Dm755 scriptbin/dyalogscript $out/bin/dyalogscript
-    substituteInPlace $out/bin/dyalogscript \
-        --subst-var-by installdir ${dyalogHome} \
-        --subst-var-by scriptdir $out/bin
+    install -Dm755 scriptbin/dyalogscript "$out/bin/dyalogscript"
+    substituteInPlace "$out/bin/dyalogscript" \
+      --replace-fail @installdir@ "$dyalogHome" \
+      --replace-fail @scriptdir@ "$out/bin"
 
     runHook postInstall
   '';
@@ -178,17 +189,20 @@ stdenv.mkDerivation (finalAttrs: {
   # Note: dyalog.rt is used internally to run child APL processes in
   preFixup = ''
     for exec in "dyalog" "dyalog.rt"; do
-        patchelf ${dyalogHome}/$exec --add-needed libncurses.so
+      patchelf "$dyalogHome/$exec" \
+        --add-needed libncurses.so
     done
   ''
   + lib.optionalString htmlRendererSupport ''
-    patchelf ${dyalogHome}/libcef.so --add-needed libudev.so --add-needed libGL.so
+    patchelf "$dyalogHome/libcef.so" \
+      --add-needed libudev.so \
+      --add-needed libGL.so
   '';
 
   meta = {
-    changelog = "https://dyalog.com/dyalog/dyalog-versions/${
-      lib.replaceStrings [ "." ] [ "" ] finalAttrs.shortVersion
-    }.htm";
+    changelog = "https://www.dyalog.com/products/dyalog-versions/${
+      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.shortVersion
+    }";
     description = "Dyalog APL interpreter";
     homepage = "https://www.dyalog.com";
     license = lib.licenses.mkLicense {
