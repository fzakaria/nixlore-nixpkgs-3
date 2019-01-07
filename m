From: "Jean-Philippe Cugnet" <jean-philippe@cugnet.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubioath-desktop: Fix the desktop icon
Date: Mon, 07 Jan 2019 12:45:45 +0000
Message-ID: <53560.patch.d5178cfc3159@nixpkgs.nixlore.dev>
In-Reply-To: <53560@nixpkgs.nixlore.dev>
References: <53560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53560/commits/d5178cfc3159231762e2ff00f18106de9bd29000
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yubioath-desktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/yubioath-desktop/default.nix b/pkgs/applications/misc/yubioath-desktop/default.nix
index 8843c821ffb4..52a5054130b2 100644
--- a/pkgs/applications/misc/yubioath-desktop/default.nix
+++ b/pkgs/applications/misc/yubioath-desktop/default.nix
@@ -27,7 +27,7 @@ python27Packages.buildPythonApplication rec {
       cp resources/yubioath*.{icns,ico,png,xpm} $out/share/yubioath/icons
       substituteInPlace $out/share/applications/yubioath.desktop \
         --replace 'Exec=yubioath-gui' "Exec=$out/bin/yubioath-gui" \
-        --replace 'Icon=yubioath' "Icon=$out/share/yubioath/icons"
+        --replace 'Icon=yubioath' "Icon=$out/share/yubioath/icons/yubioath-desktop.png"
 
     '';
 
