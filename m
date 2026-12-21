From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muse-sounds-manager: 2.3.0.984 -> 2.3.3.1011
Date: Mon, 21 Dec 2026 11:39:31 +0000
Message-ID: <605460.patch.a6ef1972c39c@nixpkgs.nixlore.dev>
In-Reply-To: <605460@nixpkgs.nixlore.dev>
References: <605460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605460/commits/a6ef1972c39c461a1dc86cb4ae7a4f68b793fc21
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Muse Sounds Manager tarball is now signed since 2.3.2. This commit also add signature verification into the derivation.

Changelog: https://support.musehub.com/en/articles/15070607-changelog#h_191c35b1c4
---
 .../mu/muse-sounds-manager/package.nix        | 125 +++++++++++-------
 1 file changed, 77 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index 4575a78b0d27..46ff8f13395c 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -13,62 +13,91 @@
   libice,
   libsm,
   openssl,
+  gnupg,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "muse-sounds-manager";
-  version = "2.3.0.984";
-
-  # Permalink from https://support.musehub.com/en/articles/15070607-changelog
-  src = fetchurl {
-    url = "https://muse-cdn.com/muse-sounds-manager/Muse_Sounds_Manager_x64_${finalAttrs.version}.tar.gz";
-    hash = "sha256-oSHNt64RXqogzvwNrfgk/we8qCztnuVcBS8S2iWKUgQ=";
+let
+  publicKeys = {
+    "55E56E87253268905D61554226EF34113E338109" = fetchurl {
+      url = "https://web.archive.org/web/20261221103849if_/https://muse-cdn.com/muse-sounds-manager-signing-key.asc";
+      hash = "sha256-qevQ619xMJLkwFoJYitErQx3PImhVqUmA+VSWBHgpXQ=";
+    };
   };
+in 
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "muse-sounds-manager";
+    version = "2.3.3.1011";
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    fontconfig
-    stdenv.cc.cc
-    zlib
-  ]
-  ++ finalAttrs.runtimeDependencies;
+    # Permalinks from https://support.musehub.com/en/articles/15070607-changelog
+    src = fetchurl (srcFinalAttrs: {
+      url = "https://muse-cdn.com/muse-sounds-manager/Muse_Sounds_Manager_x64_${finalAttrs.version}.tar.gz";
+      hash = "sha256-6O9FxUtNEpwm6xyEmCtwf2sHlvkcglqHUG9V9WHToYM=";
 
-  runtimeDependencies = map lib.getLib [
-    icu
-    libx11
-    libxext
-    libxi
-    libxrandr
-    libice
-    libsm
-    openssl
-  ];
+      nativeBuildInputs = [ gnupg ];
+      downloadToTemp = true;
 
-  installPhase = ''
-    runHook preInstall
+      derivationArgs = {
+        signature = fetchurl {
+          url = "https://muse-cdn.com/muse-sounds-manager/Muse_Sounds_Manager_x64_${finalAttrs.version}.tar.gz.asc";
+          hash = "sha256-4keTohaVfQwn+S4UYWnyaXlT69qooSJnvGOEcw/1fOU=";
+        };
+      };
 
-    mkdir -p $out $out/share/applications $out/share/icons
-    cp -p -R bin/ $out/
-    cp -p res/*.desktop $out/share/applications
-    cp -p -R res/icons $out/share
+      postFetch = ''
+        pushd $(mktemp -d)
+        export GNUPGHOME=./gnupg
+        mkdir -m 700 -p $GNUPGHOME
+        gpg --import ${publicKeys."55E56E87253268905D61554226EF34113E338109"}
+        gpg --batch --verify ${srcFinalAttrs.signature} $downloadedFile
+        popd
+        mv $downloadedFile $out
+      '';
+    });
 
-    runHook postInstall
-  '';
+    nativeBuildInputs = [
+      autoPatchelfHook
+    ];
 
-  dontStrip = true;
+    buildInputs = [
+      fontconfig
+      stdenv.cc.cc
+      zlib
+    ]
+    ++ finalAttrs.runtimeDependencies;
 
-  meta = {
-    description = "Manage Muse Sounds (Muse Hub) libraries for MuseScore";
-    homepage = "https://musescore.org/";
-    license = lib.licenses.unfree;
-    mainProgram = "muse-sounds-manager";
-    maintainers = with lib.maintainers; [
-      sarunint
+    runtimeDependencies = map lib.getLib [
+      icu
+      libx11
+      libxext
+      libxi
+      libxrandr
+      libice
+      libsm
+      openssl
     ];
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out $out/share/applications $out/share/icons
+      cp -p -R bin/ $out/
+      cp -p res/*.desktop $out/share/applications
+      cp -p -R res/icons $out/share
+
+      runHook postInstall
+    '';
+
+    dontStrip = true;
+
+    meta = {
+      description = "Manage Muse Sounds (Muse Hub) libraries for MuseScore";
+      homepage = "https://musescore.org/";
+      license = lib.licenses.unfree;
+      mainProgram = "muse-sounds-manager";
+      maintainers = with lib.maintainers; [
+        sarunint
+      ];
+      platforms = [ "x86_64-linux" ];
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  })
