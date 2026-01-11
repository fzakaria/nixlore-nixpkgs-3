From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] irori: support all Linux platforms
Date: Sun, 11 Jan 2026 05:18:54 +0000
Message-ID: <478929.patch.81b16e09052a@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/81b16e09052ac415a7f698ca5bd04aa846dc16ba
X-GitHub-Login: DeimElias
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
