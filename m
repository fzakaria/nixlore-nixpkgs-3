From: "lufia" <lufia@lufia.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: fix darwin build
Date: Wed, 06 Sep 2017 03:00:51 +0000
Message-ID: <29044.patch.6748a50b98a4@nixpkgs.nixlore.dev>
In-Reply-To: <29044@nixpkgs.nixlore.dev>
References: <29044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29044/commits/6748a50b98a4d214f9a37b628b140aa065abf449
X-GitHub-Login: lufia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index e10d97a047b4..ad291c7618af 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -9,6 +9,8 @@
 assert releaseType == "alpha"
     || releaseType == "headless"
     || releaseType == "demo";
+assert stdenv.system == "x86_64-linux"
+    || stdenv.system == "i686-linux";
 
 let
 
