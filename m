From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] qui: name the NixOS test after nixosTests.qui
Date: Thu, 24 Dec 2026 09:41:05 +0000
Message-ID: <606832.patch.62a1b244e952@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/62a1b244e9523b860ff4ca43044e6ba1b3781189
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094105.pba6VEr2eFG3ApVJGVDR9Vp44e8FQDo5fNe-kKeUvaE@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 5d9cb78ebe871f731a9dded23301b06550590be6)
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
