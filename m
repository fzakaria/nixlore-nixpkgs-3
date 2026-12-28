From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] insomnia: use finalAttrs for appimage
Date: Mon, 28 Dec 2026 20:11:23 +0000
Message-ID: <608643.patch.45c8ee828260@nixpkgs.nixlore.dev>
In-Reply-To: <608643@nixpkgs.nixlore.dev>
References: <608643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608643/commits/45c8ee828260a44c7f85b36e8836c263673fb773
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201123.W2mNd72Dkgvke2zCzs0zoDLZjCo03bvzwdqNefjXnGo@z>

---
 pkgs/by-name/in/insomnia/package.nix | 26 ++++++++++----------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/in/insomnia/package.nix b/pkgs/by-name/in/insomnia/package.nix
index cf6600dce61c..dc6ac332304a 100644
--- a/pkgs/by-name/in/insomnia/package.nix
+++ b/pkgs/by-name/in/insomnia/package.nix
@@ -60,7 +60,7 @@ if stdenv.hostPlatform.isDarwin then
     '';
   }
 else
-  appimageTools.wrapType2 {
+  appimageTools.wrapType2 (finalAttrs: {
     inherit
       pname
       version
@@ -68,18 +68,12 @@ else
       meta
       ;
 
-    extraInstallCommands =
-      let
-        appimageContents = appimageTools.extract {
-          inherit pname version src;
-        };
-      in
-      ''
-        # Install XDG Desktop file and its icon
-        install -Dm444 ${appimageContents}/insomnia.desktop -t $out/share/applications
-        install -Dm444 ${appimageContents}/insomnia.png -t $out/share/icons/
-        # Replace wrong exec statement in XDG Desktop file
-        substituteInPlace $out/share/applications/insomnia.desktop \
-            --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=insomnia'
-      '';
-  }
+    extraInstallCommands = ''
+      # Install XDG Desktop file and its icon
+      install -Dm444 ${finalAttrs.contents}/insomnia.desktop -t $out/share/applications
+      install -Dm444 ${finalAttrs.contents}/insomnia.png -t $out/share/icons/
+      # Replace wrong exec statement in XDG Desktop file
+      substituteInPlace $out/share/applications/insomnia.desktop \
+          --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=insomnia'
+    '';
+  })
