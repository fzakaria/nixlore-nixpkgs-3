From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dbgate: use finalAttrs for appimage
Date: Mon, 28 Dec 2026 20:11:19 +0000
Message-ID: <608643.patch.0072e075e910@nixpkgs.nixlore.dev>
In-Reply-To: <608643@nixpkgs.nixlore.dev>
References: <608643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608643/commits/0072e075e910ca336c2f9a0d293db431cf34f1a6
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbgate/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/db/dbgate/package.nix b/pkgs/by-name/db/dbgate/package.nix
index 83724d22158b..9b658837188d 100644
--- a/pkgs/by-name/db/dbgate/package.nix
+++ b/pkgs/by-name/db/dbgate/package.nix
@@ -70,10 +70,7 @@ if stdenv.hostPlatform.isDarwin then
     '';
   }
 else
-  let
-    appimageContents = appimageTools.extract { inherit pname src version; };
-  in
-  appimageTools.wrapType2 {
+  appimageTools.wrapType2 (finalAttrs: {
     inherit
       pname
       version
@@ -83,9 +80,9 @@ else
       ;
 
     extraInstallCommands = ''
-      install -Dm644 ${appimageContents}/dbgate.desktop -t $out/share/applications
+      install -Dm644 ${finalAttrs.contents}/dbgate.desktop -t $out/share/applications
       substituteInPlace $out/share/applications/dbgate.desktop \
         --replace-warn "Exec=AppRun --no-sandbox" "Exec=dbgate"
-      cp -r ${appimageContents}/usr/share/icons $out/share
+      cp -r ${finalAttrs.contents}/usr/share/icons $out/share
     '';
-  }
+  })
