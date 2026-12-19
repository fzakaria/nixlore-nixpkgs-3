From: "yarncat" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fast: use finalAttrs instead of rec
Date: Sat, 19 Dec 2026 17:58:06 +0000
Message-ID: <604744.patch.b1131ac69c5c@nixpkgs.nixlore.dev>
In-Reply-To: <604744@nixpkgs.nixlore.dev>
References: <604744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604744/commits/b1131ac69c5c9ef135bc7ca04db6d5de6d0fe879
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fast/package.nix b/pkgs/by-name/fa/fast/package.nix
index 61f77ee46591..c9835f77a0d0 100644
--- a/pkgs/by-name/fa/fast/package.nix
+++ b/pkgs/by-name/fa/fast/package.nix
@@ -3,7 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "fast";
   version = "0.1.0";
 
@@ -12,7 +12,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "maaslalani";
     repo = "fast";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/Li5AAuuHkVqJzmh38g5CPQXWj4RY0TRwvtjlpydosg=";
   };
 
@@ -26,4 +26,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ yarn ];
     platforms = lib.platforms.unix;
   };
-}
+})
