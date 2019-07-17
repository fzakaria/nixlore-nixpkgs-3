From: "Austin Seipp" <as@fastly.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-packages: add static exe alias for haskell 'shake' package
Date: Wed, 17 Jul 2019 21:26:52 +0000
Message-ID: <65005.patch.84fd08d876e5@nixpkgs.nixlore.dev>
In-Reply-To: <65005@nixpkgs.nixlore.dev>
References: <65005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65005/commits/84fd08d876e5d993002ba462085ee12bf29f0650
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <as@fastly.com>
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68a722b9af8b..bde0167c94d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9688,6 +9688,8 @@ in
 
   scss-lint = callPackage ../development/tools/scss-lint { };
 
+  shake = haskell.lib.justStaticExecutables haskellPackages.shake;
+
   shallot = callPackage ../tools/misc/shallot { };
 
   shards = callPackage ../development/tools/build-managers/shards { };
