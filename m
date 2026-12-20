From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] irori: support all Linux platforms
Date: Sun, 20 Dec 2026 20:18:35 +0000
Message-ID: <605185.patch.3072058a2121@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/3072058a2121192b827a7f9400348140981ef6c6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irori/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ir/irori/package.nix b/pkgs/by-name/ir/irori/package.nix
index 032ddd60f895..476a5dd0b0a7 100644
--- a/pkgs/by-name/ir/irori/package.nix
+++ b/pkgs/by-name/ir/irori/package.nix
@@ -73,6 +73,6 @@ steam.buildRuntimeEnv {
   passthru = { inherit (irori-unwrapped) providedSessions; };
 
   meta = irori-unwrapped.meta // {
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 }
