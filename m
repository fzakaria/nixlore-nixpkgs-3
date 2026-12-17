From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] evince: fix update script for versions 48.x
Date: Thu, 17 Dec 2026 21:19:41 +0000
Message-ID: <603935.patch.2e6ad99e3e73@nixpkgs.nixlore.dev>
In-Reply-To: <603935@nixpkgs.nixlore.dev>
References: <603935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603935/commits/2e6ad99e3e730d52088c9822a525460bff70cf88
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evince/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/evince/package.nix b/pkgs/by-name/ev/evince/package.nix
index c872e89eadce..4a8c52b725dd 100644
--- a/pkgs/by-name/ev/evince/package.nix
+++ b/pkgs/by-name/ev/evince/package.nix
@@ -145,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = gnome.updateScript {
       packageName = "evince";
       # 49.alpha bumps API and breaks sushi.
-      freeze = true;
+      freeze = "49.alpha";
     };
   };
 
