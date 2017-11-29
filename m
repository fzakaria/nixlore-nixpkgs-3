From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble: fix icon symlink
Date: Wed, 29 Nov 2017 11:18:22 +0000
Message-ID: <32166.patch.1022f97d10f1@nixpkgs.nixlore.dev>
In-Reply-To: <32166@nixpkgs.nixlore.dev>
References: <32166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32166/commits/1022f97d10f191c8127ae63704f66c95cefffb25
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index a611e2cf3ee8..283307fc9de5 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -90,7 +90,7 @@ let
 
       mkdir -p $out/share/icons{,/hicolor/scalable/apps}
       cp icons/mumble.svg $out/share/icons
-      ln -s $out/share/icon/mumble.svg $out/share/icons/hicolor/scalable/apps
+      ln -s $out/share/icons/mumble.svg $out/share/icons/hicolor/scalable/apps
     '';
   } source;
 
