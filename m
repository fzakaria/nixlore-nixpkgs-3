From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: fix opening URLs from associated mime types
Date: Tue, 04 Aug 2015 21:38:47 +0000
Message-ID: <9117.patch.501f66795833@nixpkgs.nixlore.dev>
In-Reply-To: <9117@nixpkgs.nixlore.dev>
References: <9117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9117/commits/501f667958336b2e9680b1aaee78d7db2f1e41c7
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It helps to actually pass the URL to chromium :)

Related to #4370
---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 1b5da0763e70..96852e93cb91 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -41,7 +41,7 @@ let
 
   desktopItem = makeDesktopItem {
     name = "chromium";
-    exec = "chromium";
+    exec = "chromium %U";
     icon = "${chromium.browser}/share/icons/hicolor/48x48/apps/chromium.png";
     comment = "An open source web browser from Google";
     desktopName = "Chromium";
