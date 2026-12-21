From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] qui: name the NixOS test after nixosTests.qui
Date: Mon, 21 Dec 2026 23:17:49 +0000
Message-ID: <605759.patch.5d9cb78ebe87@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/5d9cb78ebe871f731a9dded23301b06550590be6
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231749.RGTltSSnlORxHhOJouuYX4OAQvXU0FBm0hcUeqaYvt8@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/qu/qui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index cb98a2e3c5ae..d4ce80d2faaa 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -67,7 +67,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { extraArgs = [ "--subpackage=web" ]; };
-    tests.testService = nixosTests.qui;
+    tests = { inherit (nixosTests) qui; };
     web = stdenvNoCC.mkDerivation (finalAttrs': {
       pname = "${finalAttrs.pname}-web";
       inherit (finalAttrs) src version;
