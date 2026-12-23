From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio: clean up packaging
Date: Wed, 23 Dec 2026 09:55:57 +0000
Message-ID: <606336.patch.c6ecd169ee80@nixpkgs.nixlore.dev>
In-Reply-To: <606336@nixpkgs.nixlore.dev>
References: <606336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606336/commits/c6ecd169ee809908c411cf95551b5b042f63c022
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio/package.nix | 61 +++++++++------------------
 1 file changed, 19 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/po/portfolio/package.nix b/pkgs/by-name/po/portfolio/package.nix
index c5dd63a9a2a1..23397540e5bd 100644
--- a/pkgs/by-name/po/portfolio/package.nix
+++ b/pkgs/by-name/po/portfolio/package.nix
@@ -10,7 +10,6 @@
   lib,
   libsecret,
   makeDesktopItem,
-  makeWrapper,
   stdenvNoCC,
   webkitgtk_4_1,
   wrapGAppsHook3,
@@ -38,32 +37,35 @@ let
     ];
   };
 
-  runtimeDeps = [
+  runtimeLibs = [
     glib
-    glib-networking
     gtk3
     libsecret
     webkitgtk_4_1
   ];
+
+  arch = stdenvNoCC.hostPlatform.parsed.cpu.name;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "PortfolioPerformance";
   version = "0.91.0";
 
   src = fetchurl {
-    url = "https://github.com/buchen/portfolio/releases/download/${finalAttrs.version}/PortfolioPerformance-${finalAttrs.version}-linux.gtk.x86_64.tar.gz";
+    url = "https://github.com/buchen/portfolio/releases/download/${finalAttrs.version}/PortfolioPerformance-${finalAttrs.version}-linux.gtk.${arch}.tar.gz";
     hash = "sha256-Oz12ufcMYpu0txKKW8VVJUeKSq1xu3hqiIdVLwNTe+M=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoPatchelfHook
     copyDesktopItems
     imagemagick
-    makeWrapper
     wrapGAppsHook3
   ];
 
-  buildInputs = runtimeDeps;
+  buildInputs = runtimeLibs ++ [ glib-networking ];
 
   dontWrapGApps = true;
 
@@ -76,37 +78,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/portfolio
     cp -av ./* $out/portfolio
 
-    # Remove all jna plugins that does not match the system
-    rm -fR $out/portfolio/plugins/com.sun.jna*/com/sun/jna/{\
-    aix-ppc,\
-    aix-ppc64,\
-    darwin-aarch64,\
-    darwin-x86-64,\
-    dragonflybsd-x86-64,\
-    freebsd-aarch64,\
-    freebsd-x86,\
-    freebsd-x86-64,\
-    linux-aarch64,\
-    linux-arm,\
-    linux-armel,\
-    linux-loongarch64,\
-    linux-mips64el,\
-    linux-ppc,\
-    linux-ppc64le,\
-    linux-riscv64,\
-    linux-s390x,\
-    linux-x86,\
-    openbsd-x86,\
-    openbsd-x86-64,\
-    sunos-sparc,\
-    sunos-sparcv9,\
-    sunos-x86,\
-    sunos-x86-64,\
-    win32,\
-    win32-aarch64,\
-    win32-x86,\
-    win32-x86-64\
-    }
+    # Remove JNA's native libraries for other platforms
+    find $out/portfolio/plugins/com.sun.jna_*/com/sun/jna -mindepth 1 -maxdepth 1 \
+      -type d -name '*-*' ! -name linux-${lib.replaceString "_" "-" arch} -exec rm -r {} +
+    rm -r $out/portfolio/plugins/com.sun.jna_*/com/sun/jna/win32
 
     # Eclipse source bundles are not needed at runtime.
     rm -f $out/portfolio/plugins/*.source_*.jar
@@ -119,12 +94,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    mkdir -p $out/bin
     makeWrapper $out/portfolio/PortfolioPerformance $out/bin/portfolio \
       "''${gappsWrapperArgs[@]}" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}" \
-      --prefix PATH : ${lib.makeBinPath [ jre ]} \
-      --set JAVA_HOME "${jre}"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
+      --prefix PATH : ${lib.makeBinPath [ jre ]}
   '';
 
   desktopItems = [
@@ -144,7 +117,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Simple tool to calculate the overall performance of an investment portfolio";
     homepage = "https://www.portfolio-performance.info/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    changelog = "https://github.com/buchen/portfolio/releases/tag/${finalAttrs.version}";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
     license = lib.licenses.epl10;
     maintainers = with lib.maintainers; [
       kilianar
