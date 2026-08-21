From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmuxPlugins.mkTmuxPlugin: support fixed-point arguments
Date: Fri, 21 Aug 2026 04:49:34 +0000
Message-ID: <554924.patch.cdce1a7b92c9@nixpkgs.nixlore.dev>
In-Reply-To: <554924@nixpkgs.nixlore.dev>
References: <554924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554924/commits/cdce1a7b92c9856732c7a41e0ee7ff7a51663dec
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aka finalAttrs

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/misc/tmux-plugins/default.nix | 120 ++++++++++++++---------------
 1 file changed, 56 insertions(+), 64 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 715f7bd5f6a2..f266149eb206 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -10,70 +10,62 @@
 let
   rtpPath = "share/tmux-plugins";
 
-  addRtp =
-    path: rtpFilePath: attrs: derivation:
-    derivation
-    // {
-      rtp = "${derivation}/${path}/${rtpFilePath}";
-    }
-    // {
-      overrideAttrs = f: mkTmuxPlugin (attrs // (if lib.isFunction f then f attrs else f));
-    };
-
-  mkTmuxPlugin =
-    a@{
-      pluginName,
-      rtpFilePath ? (builtins.replaceStrings [ "-" ] [ "_" ] pluginName) + ".tmux",
-      namePrefix ? "tmuxplugin-",
-      src,
-      unpackPhase ? "",
-      configurePhase ? ":",
-      buildPhase ? ":",
-      addonInfo ? null,
-      preInstall ? "",
-      postInstall ? "",
-      path ? lib.getName pluginName,
-      ...
-    }:
-    if lib.hasAttr "dependencies" a then
-      throw "dependencies attribute is obselete. see NixOS/nixpkgs#118034" # added 2021-04-01
-    else
-      addRtp "${rtpPath}/${path}" rtpFilePath a (
-        stdenv.mkDerivation (
-          a
-          // {
-            pname = namePrefix + pluginName;
-
-            strictDeps = true;
-            __structuredAttrs = true;
-
-            passthru.updateScript = nix-update-script { };
-
-            inherit
-              pluginName
-              unpackPhase
-              configurePhase
-              buildPhase
-              addonInfo
-              preInstall
-              postInstall
-              ;
-
-            installPhase = ''
-              runHook preInstall
-
-              target=$out/${rtpPath}/${path}
-              mkdir -p $out/${rtpPath}
-              cp -r . $target
-              if [ -n "$addonInfo" ]; then
-                echo "$addonInfo" > $target/addon-info.json
-              fi
-
-              runHook postInstall
-            '';
-          }
-        )
-      );
+  mkTmuxPlugin = lib.extendMkDerivation {
+    constructDrv = stdenv.mkDerivation;
+    extendDrvArgs =
+      finalAttrs:
+      {
+        pluginName,
+        rtpFilePath ? (builtins.replaceStrings [ "-" ] [ "_" ] finalAttrs.pluginName) + ".tmux",
+        namePrefix ? "tmuxplugin-",
+        src,
+        unpackPhase ? "",
+        configurePhase ? ":",
+        buildPhase ? ":",
+        addonInfo ? null,
+        preInstall ? "",
+        postInstall ? "",
+        path ? lib.getName finalAttrs.pluginName,
+        ...
+      }:
+      {
+        pname = (finalAttrs.namePrefix or namePrefix) + finalAttrs.pluginName;
+
+        strictDeps = true;
+        __structuredAttrs = true;
+
+        inherit
+          unpackPhase
+          configurePhase
+          buildPhase
+          addonInfo
+          preInstall
+          postInstall
+          ;
+
+        installPhase = ''
+          runHook preInstall
+
+          target=$out/${rtpPath}/${finalAttrs.path or path}
+          mkdir -p $out/${rtpPath}
+          cp -r . $target
+          if [ -n "$addonInfo" ]; then
+            echo "$addonInfo" > $target/addon-info.json
+          fi
+
+          runHook postInstall
+        '';
+
+        passthru = {
+          updateScript = nix-update-script { };
+          # .rtp is used by things like programs.tmux.plugins
+          rtp = "${finalAttrs.finalPackage}/${rtpPath}/${finalAttrs.path or path}/${
+            finalAttrs.rtpFilePath or rtpFilePath
+          }";
+        };
+      };
+
+  };
 
 in
 {
