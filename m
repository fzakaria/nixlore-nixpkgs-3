From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-credential-gcr: 2.2.3 -> 2.2.4
Date: Thu, 24 Dec 2026 21:43:57 +0000
Message-ID: <607051.patch.1ca359543b41@nixpkgs.nixlore.dev>
In-Reply-To: <607051@nixpkgs.nixlore.dev>
References: <607051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607051/commits/1ca359543b410f01f1c768599bc9eb87631aff40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-credential-gcr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docker-credential-gcr/package.nix b/pkgs/by-name/do/docker-credential-gcr/package.nix
index 1b4b771c961e..b56733ad2e88 100644
--- a/pkgs/by-name/do/docker-credential-gcr/package.nix
+++ b/pkgs/by-name/do/docker-credential-gcr/package.nix
@@ -9,20 +9,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "docker-credential-gcr";
-  version = "2.2.3";
+  version = "2.2.4";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "docker-credential-gcr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ffr0Isxqgb2LcRJys8lFBzewKJ7z/ABTfucYitj0H/8=";
+    hash = "sha256-Ack1g6KYmr3AKyyh7Pi0piRW8wyotiN2m1A3/pHkGlA=";
   };
 
   postPatch = ''
     rm -rf ./test
   '';
 
-  vendorHash = "sha256-CGSVmyne/yIiRqEky5UjiA6hq+fn96wvnLcEu7u14rs=";
+  vendorHash = "sha256-Gxz+LeT1YmGgjjz6IivL2n2EekTu/t085yWxGwjp6p0=";
 
   env.CGO_ENABLED = 0;
 
