From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] readline: Don't attempt to check for broken wcwidth
Date: Sat, 28 Oct 2017 00:06:53 +0000
Message-ID: <30882.patch.3f9d004cdd30@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/3f9d004cdd30dd851a8b7158899ffa0abb3d8982
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test requires running code on the target.
---
 pkgs/development/libraries/readline/6.3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/readline/6.3.nix b/pkgs/development/libraries/readline/6.3.nix
index 75c25e12d667..0372da1c8918 100644
--- a/pkgs/development/libraries/readline/6.3.nix
+++ b/pkgs/development/libraries/readline/6.3.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   configureFlags =
     stdenv.lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
-    [ # This test requires running host code
+    [ # This test requires running target code
       "bash_cv_wcwidth_broken=no"
     ];
 
