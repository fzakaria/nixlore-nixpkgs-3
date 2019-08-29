From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Fix invidious runtime error (to get a different one anyways)
Date: Thu, 29 Aug 2019 00:44:31 +0000
Message-ID: <67664.patch.6a9060f0c570@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664/commits/6a9060f0c570ba96a58fd2c7e7f4609fdde3b7d4
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/omarroth/invidious/issues/923
---
 pkgs/servers/invidious/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
index 03f5f6340353..0b29885a86a4 100644
--- a/pkgs/servers/invidious/default.nix
+++ b/pkgs/servers/invidious/default.nix
@@ -30,6 +30,7 @@ crystal.buildCrystalPackage rec {
 
   shardsFile = ./shards.nix;
   crystalBinaries.invidious.src = "src/invidious.cr";
+  crystalBinaries.invidious.options = [ ];
 
   buildInputs = [ libxml2 sqlite openssl_1_0_2 ];
 
