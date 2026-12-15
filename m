From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicati: fix license
Date: Tue, 15 Dec 2026 14:30:39 +0000
Message-ID: <602793.patch.8b26e58bcba0@nixpkgs.nixlore.dev>
In-Reply-To: <602793@nixpkgs.nixlore.dev>
References: <602793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602793/commits/8b26e58bcba02fbece1f1456fc8343e34f212935
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicati was re-licensed in 2024 and now includes files licensed under
the "Duplicati Inc Software License", which is a proprietary license.
---
 pkgs/by-name/du/duplicati/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index 81bdc20911ca..5777ea267b70 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -174,7 +174,12 @@ buildDotnetModule {
   meta = {
     description = "Free backup client that securely stores encrypted, incremental, compressed backups on cloud storage services and remote file servers";
     homepage = "https://www.duplicati.com/";
-    license = lib.licenses.lgpl21;
+    license =
+      with lib.licenses;
+      AND [
+        mit
+        unfree
+      ];
     maintainers = with lib.maintainers; [
       nyanloutre
       bot-wxt1221
