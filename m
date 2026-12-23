From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/47] gomi: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:34 +0000
Message-ID: <606552.patch.608852388a04@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/608852388a0436e8e7326be067fda2a32ccfdacb
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomi/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index 70ed3a91c9cc..85a1941f2c3b 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -34,10 +34,12 @@ buildGoModule (finalAttrs: {
     "-X main.version=v${finalAttrs.version}"
   ];
   preBuild = ''
-    ldflags+=" -X main.revision=$(cat ldflags_revision)"
-    ldflags+=" -X main.buildDate=$(cat ldflags_buildDate)"
+    ldflags+=("-X main.revision=$(cat ldflags_revision)")
+    ldflags+=("-X main.buildDate=$(cat ldflags_buildDate)")
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Replacement for UNIX rm command";
     homepage = "https://github.com/babarot/gomi";
