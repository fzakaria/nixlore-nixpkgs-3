From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merecat: remove fgaz from maintainers
Date: Fri, 01 Jan 2027 17:53:39 +0000
Message-ID: <610234.patch.70d226a753d4@nixpkgs.nixlore.dev>
In-Reply-To: <610234@nixpkgs.nixlore.dev>
References: <610234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610234/commits/70d226a753d4ca71e584d39381c62f9c1cd01b71
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/merecat.nix             | 4 ++--
 pkgs/by-name/me/merecat/package.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/merecat.nix b/nixos/tests/merecat.nix
index db790dff41e8..08872971238d 100644
--- a/nixos/tests/merecat.nix
+++ b/nixos/tests/merecat.nix
@@ -1,8 +1,8 @@
 { pkgs, ... }:
 {
   name = "merecat";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ fgaz ];
+  meta = {
+    maintainers = [ ];
   };
 
   nodes.machine =
diff --git a/pkgs/by-name/me/merecat/package.nix b/pkgs/by-name/me/merecat/package.nix
index 281863f21309..c13e09dd9dda 100644
--- a/pkgs/by-name/me/merecat/package.nix
+++ b/pkgs/by-name/me/merecat/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Small and made-easy HTTP/HTTPS server based on Jef Poskanzer's thttpd";
     homepage = "https://troglobit.com/projects/merecat/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fgaz ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     # Strange header and/or linker errors
     broken = stdenv.hostPlatform.isDarwin;
