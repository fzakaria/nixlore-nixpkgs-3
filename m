From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphone: fix startup crash with QT_STYLE_OVERRIDE
Date: Tue, 29 Dec 2026 16:09:21 +0000
Message-ID: <608988.patch.cbc9e7d1e914@nixpkgs.nixlore.dev>
In-Reply-To: <608988@nixpkgs.nixlore.dev>
References: <608988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608988/commits/cbc9e7d1e914c542d066277b4ed5c484e00b9c12
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt widget styles such as adwaita can lack a matching QML module. Unset the override in the Linphone wrapper so loading the notification component does not abort startup.
---
 .../instant-messengers/linphone/linphone-desktop/default.nix    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
index f2e5f176e2e2..0e46c2e363ee 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
@@ -156,6 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
     qtWrapperArgs+=(
       "''${gappsWrapperArgs[@]}"
       --unset QML2_IMPORT_PATH
+      # Widget styles without a matching QML module (e.g. adwaita) crash Linphone on startup.
+      --unset QT_STYLE_OVERRIDE
       --set MEDIASTREAMER_PLUGINS_DIR $out/lib/mediastreamer/plugins
     )
   '';
