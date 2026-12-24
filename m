From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mgba: set __structuredAttrs
Date: Thu, 24 Dec 2026 06:08:42 +0000
Message-ID: <606794.patch.fc14e956346b@nixpkgs.nixlore.dev>
In-Reply-To: <606794@nixpkgs.nixlore.dev>
References: <606794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606794/commits/fc14e956346b26a6d490ffe745c9cc28f06ee5c8
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mg/mgba/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
index 2f8164c851fe..54430775267f 100644
--- a/pkgs/by-name/mg/mgba/package.nix
+++ b/pkgs/by-name/mg/mgba/package.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_DISCORD_RPC" enableDiscordRpc)
   ];
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   dontWrapGApps = true;
