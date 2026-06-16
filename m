From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomacro: 2.7-unstable-2024-01-07 -> 2.7-unstable-2026-12-13
Date: Tue, 16 Jun 2026 07:49:16 +0000
Message-ID: <532222.patch.ec5b5a99cc85@nixpkgs.nixlore.dev>
In-Reply-To: <532222@nixpkgs.nixlore.dev>
References: <532222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532222/commits/ec5b5a99cc85cf8edae12715eceaf772049417ae
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomacro/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/gomacro/package.nix b/pkgs/by-name/go/gomacro/package.nix
index 9d494f5abcd5..e601904201ea 100644
--- a/pkgs/by-name/go/gomacro/package.nix
+++ b/pkgs/by-name/go/gomacro/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "gomacro";
-  version = "2.7-unstable-2024-01-07";
+  version = "2.7-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "cosmos72";
     repo = "gomacro";
-    rev = "bf232d031933810d4a5382e17ce6c4b042a24304";
-    hash = "sha256-16u3eByFmnY12M2CEhSJKLIT0KP9nbvTv+BnqWwNTcg=";
+    rev = "866f68373d781a0b66d8e231e54a28efa7908e74";
+    hash = "sha256-iL3+bQdgmyCCLJxSQgzkR4pMCakiggNHy8k1k+N2YgM=";
   };
 
-  vendorHash = "sha256-ok71QlBHGasGVt+CGwGqhgmx5JLkQcdlU/KX+W1A5Ws=";
+  vendorHash = "sha256-vCW5DedZVSVt/rzTTQ0O5esH5pKLYrjnC2DAMcaEOtA=";
 
   subPackages = [ "." ];
 
@@ -25,6 +25,5 @@ buildGoModule {
     homepage = "https://github.com/cosmos72/gomacro";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ shofius ];
-    broken = true;
   };
-}
+})
