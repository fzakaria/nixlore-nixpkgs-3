From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/47] forgejo: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:31 +0000
Message-ID: <606552.patch.bafb1ee83b88@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/bafb1ee83b8882fc950e143101ca026a163c1151
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index a18a36eb63b8..3392db295ef3 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -113,7 +113,7 @@ buildGoModule rec {
   ];
 
   preConfigure = ''
-    export ldflags+=" -X main.ForgejoVersion=$(GITEA_VERSION=${version} make show-version-api)"
+    export ldflags+=("-X main.ForgejoVersion=$(GITEA_VERSION=${version} make show-version-api)")
   '';
 
   # expose and use the GO_TEST_PACKAGES var from the Makefile
@@ -227,6 +227,8 @@ buildGoModule rec {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Self-hosted lightweight software forge";
     homepage = "https://forgejo.org";
