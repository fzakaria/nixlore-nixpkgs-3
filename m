From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/47] gotmplfmt-hugo: fix appending to ldflags array
Date: Wed, 23 Dec 2026 17:30:18 +0000
Message-ID: <606552.patch.a68d1ee72e37@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/a68d1ee72e37f8ec6004eb6e3027585fe6131fef
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotmplfmt-hugo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotmplfmt-hugo/package.nix b/pkgs/by-name/go/gotmplfmt-hugo/package.nix
index ef02ccbad01e..da1c2b43a600 100644
--- a/pkgs/by-name/go/gotmplfmt-hugo/package.nix
+++ b/pkgs/by-name/go/gotmplfmt-hugo/package.nix
@@ -37,8 +37,8 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X main.commit=$(cat COMMIT)"
-    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=("-X main.commit=$(cat COMMIT)")
+    ldflags+=("-X main.date=$(cat SOURCE_DATE_EPOCH)")
   '';
 
   passthru.updateScript = nix-update-script { };
