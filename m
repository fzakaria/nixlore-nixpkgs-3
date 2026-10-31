From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zap: add darwin support
Date: Sat, 31 Oct 2026 02:05:08 +0000
Message-ID: <581227.patch.149965f9019c@nixpkgs.nixlore.dev>
In-Reply-To: <581227@nixpkgs.nixlore.dev>
References: <581227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581227/commits/149965f9019c04965f13c0987fb2b790d8c0fb8b
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zap/package.nix | 162 ++++++++++++++++++--------------
 1 file changed, 94 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/za/zap/package.nix b/pkgs/by-name/za/zap/package.nix
index 83af16ef821f..6200ef11599e 100644
--- a/pkgs/by-name/za/zap/package.nix
+++ b/pkgs/by-name/za/zap/package.nix
@@ -1,88 +1,114 @@
 {
-  lib,
-  stdenv,
+  copyDesktopItems,
   fetchurl,
   jre,
+  lib,
   makeDesktopItem,
-  copyDesktopItems,
   runtimeShell,
+  stdenv,
   unzip,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zap";
-  version = "2.17.0";
-  src = fetchurl {
-    url = "https://github.com/zaproxy/zaproxy/releases/download/v${finalAttrs.version}/ZAP_${finalAttrs.version}_Linux.tar.gz";
-    hash = "sha256-7+eZqqNifbaDtD8AycIQrqC3XADMjwoPBDTRK7Pd3lo=";
-  };
+stdenv.mkDerivation (
+  finalAttrs:
+  {
+    pname = "zap";
+    version = "2.17.0";
+    src =
+      if stdenv.hostPlatform.isDarwin then
+        fetchurl {
+          url = "https://github.com/zaproxy/zaproxy/releases/download/v${finalAttrs.version}/ZAP_${finalAttrs.version}_Crossplatform.zip";
+          hash = "sha256-lMj3Z7HC6U8Ntms65WUU1eP1pyjuG2x5jgyP4tYfv/A=";
+        }
+      else
+        fetchurl {
+          url = "https://github.com/zaproxy/zaproxy/releases/download/v${finalAttrs.version}/ZAP_${finalAttrs.version}_Linux.tar.gz";
+          hash = "sha256-7+eZqqNifbaDtD8AycIQrqC3XADMjwoPBDTRK7Pd3lo=";
+        };
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "zap";
-      exec = "zap";
-      icon = "zap";
-      desktopName = "Zed Attack Proxy";
-      categories = [
-        "Development"
-        "Security"
-        "System"
-      ];
-    })
-  ];
+    zapHome =
+      if stdenv.hostPlatform.isDarwin then
+        ''\$HOME/Library/Application\ Support/ZAP''
+      else
+        ''\$HOME/.ZAP'';
 
-  buildInputs = [ jre ];
+    desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+      (makeDesktopItem {
+        name = "zap";
+        exec = "zap";
+        icon = "zap";
+        desktopName = "Zed Attack Proxy";
+        categories = [
+          "Development"
+          "Security"
+          "System"
+        ];
+      })
+    ];
 
-  nativeBuildInputs = [
-    copyDesktopItems
-    unzip
-  ];
+    buildInputs = [ jre ];
 
-  # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
-  version_tag = "20012000";
+    nativeBuildInputs =
+      if stdenv.hostPlatform.isDarwin then
+        [ unzip ]
+      else
+        [
+          copyDesktopItems
+          unzip
+        ];
 
-  # Copying config and adding version tag before first use to avoid permission
-  # issues if zap tries to copy config on it's own.
-  installPhase = ''
-    runHook preInstall
+    # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
+    version_tag = "20012000";
 
-    mkdir -p $out/{bin,share}
+    # Copying config and adding version tag before first use to avoid permission
+    # issues if zap tries to copy config on it's own.
+    installPhase = ''
+        runHook preInstall
 
-    cp -pR . "$out/share/zap/"
+        mkdir -p $out/{bin,share}
 
-    for size in 16 32 48 64 128 256 512 1024; do
-      iconDir="$out/share/icons/hicolor/''${size}x''${size}/apps"
-      mkdir -p "$iconDir"
-      unzip -p "zap-${finalAttrs.version}.jar" "resource/zap''${size}x''${size}.png" > "$iconDir/zap.png"
-    done
+        cp -pR . "$out/share/zap/"
 
-    cat >> "$out/bin/zap" << EOF
-    #!${runtimeShell}
-    export PATH="${lib.makeBinPath [ jre ]}:\$PATH"
-    export JAVA_HOME='${jre}'
-    if ! [ -f "\$HOME/.ZAP/config.xml" ];then
-      mkdir -p "\$HOME/.ZAP"
-      head -n 2 $out/share/zap/xml/config.xml > "\$HOME/.ZAP/config.xml"
-      echo "<version>${finalAttrs.version_tag}</version>" >> "\$HOME/.ZAP/config.xml"
-      tail -n +3 $out/share/zap/xml/config.xml >> "\$HOME/.ZAP/config.xml"
-    fi
-    exec "$out/share/zap/zap.sh"  "\$@"
-    EOF
+      for size in 16 32 48 64 128 256 512 1024; do
+        iconDir="$out/share/icons/hicolor/''${size}x''${size}/apps"
+        mkdir -p "$iconDir"
+        unzip -p "zap-${finalAttrs.version}.jar" "resource/zap''${size}x''${size}.png" > "$iconDir/zap.png"
+      done
 
-    chmod u+x  "$out/bin/zap"
+        cat >> "$out/bin/zap" << EOF
+        #!${runtimeShell}
+        export PATH="${lib.makeBinPath [ jre ]}:\$PATH"
+        export JAVA_HOME='${jre}'
+        if ! [ -f "\$HOME/.ZAP/config.xml" ];then
+          mkdir -p "\$HOME/.ZAP"
+          head -n 2 $out/share/zap/xml/config.xml > "\$HOME/.ZAP/config.xml"
+          echo "<version>${finalAttrs.version_tag}</version>" >> "\$HOME/.ZAP/config.xml"
+          tail -n +3 $out/share/zap/xml/config.xml >> "\$HOME/.ZAP/config.xml"
+        fi
+        exec "$out/share/zap/zap.sh"  "\$@"
+        EOF
 
-    runHook postInstall
-  '';
+        chmod u+x  "$out/bin/zap"
 
-  meta = {
-    homepage = "https://www.zaproxy.org/";
-    description = "Java application for web penetration testing";
-    maintainers = with lib.maintainers; [
-      mog
-      rafael
-    ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.asl20;
-    mainProgram = "zap";
-  };
-})
+        runHook postInstall
+    '';
+
+    meta = {
+      homepage = "https://www.zaproxy.org/";
+      description = "Java application for web penetration testing";
+      maintainers = with lib.maintainers; [
+        mog
+        rafael
+      ];
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      license = lib.licenses.asl20;
+      mainProgram = "zap";
+    };
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Remove webdriver add-ons for different platforms
+    postPatch = ''
+      rm plugin/webdriverlinux-*.zap plugin/webdriverwindows-*.zap
+    '';
+  }
+)
