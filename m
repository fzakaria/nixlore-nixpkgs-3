From: "Martin Puppe" <dev@mpuppe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nextcloud-client: integrate with GNOME keyring
Date: Wed, 23 Oct 2019 23:26:27 +0000
Message-ID: <71874.patch.538d0da0bf96@nixpkgs.nixlore.dev>
In-Reply-To: <71874@nixpkgs.nixlore.dev>
References: <71874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71874/commits/538d0da0bf961374c903e0c556a0cde851877fc8
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nextcloud-client now *actually* uses libsecret (via qtkeychain), which
enables integration with the GNOME keyring for real this time.
---
 pkgs/applications/networking/nextcloud-client/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
index 27ccbf6d88a6..0dcc342c2e9a 100644
--- a/pkgs/applications/networking/nextcloud-client/default.nix
+++ b/pkgs/applications/networking/nextcloud-client/default.nix
@@ -16,6 +16,12 @@
 , sqlite
 }:
 
+let
+  qtkeychainWithLibsecret = qtkeychain.override {
+    withLibsecret = true;
+  };
+in
+
 mkDerivation rec {
   pname = "nextcloud-client";
   version = "2.6.0";
@@ -42,7 +48,7 @@ mkDerivation rec {
     openssl
     pcre
     qtbase
-    qtkeychain
+    qtkeychainWithLibsecret
     qttools
     qtwebengine
     qtwebkit
