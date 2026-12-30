From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nickel: use nix 2.35, drop unnecessary boost buildInput
Date: Wed, 30 Dec 2026 17:16:36 +0000
Message-ID: <609506.patch.478a3364487a@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506/commits/478a3364487aba4de761c2fea08b78f1fe921d24
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.34 is on the way out the door, while boost dependency should
be taken from the nix closure and not the default boost. Moreover,
boost is a propagated build dependency so that listing it explicitly
is not necessary and just omitting it will do the right thing.
---
 pkgs/by-name/ni/nickel/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index 9bb13fba50e5..3c9bb32d11e1 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  boost,
   rustPlatform,
   fetchFromGitHub,
   python3,
@@ -44,8 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     oniguruma
   ]
   ++ lib.optionals enableNixImport [
-    nixVersions.nix_2_34
-    boost
+    nixVersions.nix_2_35
   ];
 
   buildFeatures = lib.optionals enableNixImport [ "nix-experimental" ];
