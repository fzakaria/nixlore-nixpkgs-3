From: "Nia" <46850780+nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tpsecore: add darwin platforms
Date: Thu, 31 Dec 2026 12:57:20 +0000
Message-ID: <609806.patch.c899dca0d255@nixpkgs.nixlore.dev>
In-Reply-To: <609806@nixpkgs.nixlore.dev>
References: <609806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609806/commits/c899dca0d2552cee57c531e9b8f7b1f986f35fc5
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpsecore/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tp/tpsecore/package.nix b/pkgs/by-name/tp/tpsecore/package.nix
index 15b13b0106b8..a65b97ad6071 100644
--- a/pkgs/by-name/tp/tpsecore/package.nix
+++ b/pkgs/by-name/tp/tpsecore/package.nix
@@ -56,6 +56,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://gitlab.com/UniQMG/tpsecore";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ huantian ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
