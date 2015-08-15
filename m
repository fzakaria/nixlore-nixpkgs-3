From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: improvement.
Date: Sat, 15 Aug 2015 22:33:30 +0000
Message-ID: <9269.patch.cff84b2a71c7@nixpkgs.nixlore.dev>
In-Reply-To: <9269@nixpkgs.nixlore.dev>
References: <9269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9269/commits/cff84b2a71c75e8ae0cc479bb2bd9b8dce40fac0
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed `*.desktop` refering to nix store for its icon.
---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 96852e93cb91..9a7f4a2757ef 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -42,7 +42,7 @@ let
   desktopItem = makeDesktopItem {
     name = "chromium";
     exec = "chromium %U";
-    icon = "${chromium.browser}/share/icons/hicolor/48x48/apps/chromium.png";
+    icon = "chromium";
     comment = "An open source web browser from Google";
     desktopName = "Chromium";
     genericName = "Web browser";
