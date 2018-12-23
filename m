From: "Fernando Paredes Garcia" <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] #52728 palemoon-bin: better fit contributing guidelines
Date: Sun, 23 Dec 2018 16:11:16 +0000
Message-ID: <52728.patch.3529e4f486a4@nixpkgs.nixlore.dev>
In-Reply-To: <52728@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728/commits/3529e4f486a4653a6eb6536db8f100e2da1bf410
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/palemoon-bin/default.nix      | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/palemoon-bin/default.nix b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
index 2a56cfa6d051..7f69c09b8636 100644
--- a/pkgs/applications/networking/browsers/palemoon-bin/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
@@ -61,7 +61,7 @@ StartupNotify=true"
   #'';
 
   meta = with stdenv.lib; {
-    description = "Palemoon, Goanna-based web browser";
+    description = "Goanna-based web browser";
     longDescription = ''
       Pale Moon is an Open Source, Goanna-based web browser focusing on
       efficiency and customization.
@@ -73,9 +73,12 @@ StartupNotify=true"
       experience, while offering full customization and a growing collection of
       extensions and themes to make the browser truly your own.
     '';
-    homepage    = https://www.palemoon.org/;
-    license     = http://www.palemoon.org/licensing.shtml;
+    homepage = https://www.palemoon.org/;
+    license = {
+      free = false;
+      url = https://www.palemoon.org/licensing.shtml;
+    };
     maintainers = with maintainers; [ rnhmjoj AndersonTorres ];
-    platforms   = platforms.linux;
+    platforms = platforms.linux;
   };
 }
