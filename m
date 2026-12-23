From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/47] backrest: fix appending to ldflags array
Date: Wed, 23 Dec 2026 17:30:24 +0000
Message-ID: <606552.patch.9f4517758d5f@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/9f4517758d5f43a93d62bff13fabfc3fd26713ad
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backrest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 1a602270f8d0..eca44f89c3b6 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -123,7 +123,7 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X main.commit=$(cat COMMIT)"
+    ldflags+=("-X main.commit=$(cat COMMIT)")
 
     mkdir -p ./webui/dist
     cp -r ${finalAttrs.passthru.frontend}/* ./webui/dist
