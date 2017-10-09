From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox wrapper: add missing space in antiquotes
Date: Mon, 09 Oct 2017 08:04:14 +0000
Message-ID: <30242.patch.4358d5bfbbbb@nixpkgs.nixlore.dev>
In-Reply-To: <30242@nixpkgs.nixlore.dev>
References: <30242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30242/commits/4358d5bfbbbbdbb2e7ef1b6ba083901221330f5b
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/wrapper.nix        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index dd4cb439c1fa..f4f06f243b1c 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -116,13 +116,13 @@ let
             --prefix-contents PATH ':' "$(filterExisting $(addSuffix /extra-bin-path $plugins))" \
             --suffix PATH ':' "$out/bin" \
             --set MOZ_APP_LAUNCHER "${browserName}${nameSuffix}" \
-            --set MOZ_SYSTEM_DIR "$out/lib/mozilla" \
-            ${lib.optionalString (!ffmpegSupport)
-                ''--prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"''
-            + lib.optionalString (browser ? gtk3)
-                ''--prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
-                  --suffix XDG_DATA_DIRS : '${gnome3.defaultIconTheme}/share'
-                ''
+            --set MOZ_SYSTEM_DIR "$out/lib/mozilla"${
+              lib.optionalString (!ffmpegSupport) '' \
+              --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"''
+            }${
+              lib.optionalString (browser ? gtk3) '' \
+                --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
+                --suffix XDG_DATA_DIRS : "${gnome3.defaultIconTheme}/share"''
             }
 
         if [ -e "${browser}/share/icons" ]; then
