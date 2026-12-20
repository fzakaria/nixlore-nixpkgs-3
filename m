From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nero-umu: support all Linux platforms
Date: Sun, 20 Dec 2026 20:18:31 +0000
Message-ID: <605185.patch.5cf018b76a6b@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/5cf018b76a6b88d6bf463bc90ad9e5e60cbac8a4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nero-umu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nero-umu/package.nix b/pkgs/by-name/ne/nero-umu/package.nix
index fc5decfd4ed5..05e97f7a3210 100644
--- a/pkgs/by-name/ne/nero-umu/package.nix
+++ b/pkgs/by-name/ne/nero-umu/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Fast and efficient Proton prefix runner and manager using umu as backend";
     license = lib.licenses.gpl3Plus;
     mainProgram = "nero-umu";
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       ern775
       blghnks
