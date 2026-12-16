From: "Jeff Huffman" <tejing@tejing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Wed, 16 Dec 2026 17:54:15 +0000
Message-ID: <603305.patch.bddfd4681a85@nixpkgs.nixlore.dev>
In-Reply-To: <603305@nixpkgs.nixlore.dev>
References: <603305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603305/commits/bddfd4681a85faf8321008099a5592ac4a368b30
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/resholve-utils.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
index 648de4bddea7..4161546f1ac8 100644
--- a/pkgs/development/misc/resholve/resholve-utils.nix
+++ b/pkgs/development/misc/resholve/resholve-utils.nix
@@ -288,6 +288,9 @@ rec {
         postFixup = unresholved.postResholve;
 
         inherit (unresholved) meta strictDeps __structuredAttrs;
+      }
+      // {
+        inherit (unresholved) overrideAttrs;
       };
   };
 }
