From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] WIP: qtcreator: enable Qt documentation and examples
Date: Sat, 12 Sep 2015 09:32:49 +0000
Message-ID: <9817.patch.0ebe4a9c31dc@nixpkgs.nixlore.dev>
In-Reply-To: <9817@nixpkgs.nixlore.dev>
References: <9817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9817/commits/0ebe4a9c31dc78fa8441ff3363fcf1f7d44287d5
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb76e4efffed..9fa5528b2330 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7911,7 +7911,7 @@ let
   });
 
   qtcreator = callPackage ../development/qtcreator {
-    qtLib = qt54;
+    qtLib = qt54.override { buildDocs = true; buildExamples = true; };
     withDocumentation = true;
   };
 
