From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/ya/yanone-kaffeesatz/package.nix
Date: Mon, 15 Jun 2026 00:50:49 +0000
Message-ID: <531833.patch.4f3009c5e489@nixpkgs.nixlore.dev>
In-Reply-To: <531833@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833/commits/4f3009c5e489d980ae2d91ab39d59c7396d2fb82
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Angel J <78835633+iamanaws@users.noreply.github.com>
---
 pkgs/by-name/ya/yanone-kaffeesatz/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
index 9cf3e9b02b92..3dbc63e24fa3 100644
--- a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
+++ b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
@@ -50,7 +50,9 @@ stdenvNoCC.mkDerivation {
 
   buildPhase = ''
     runHook preBuild
-    make build
+    # Remove prebuilt fonts
+    rm -r fonts
+    gftools builder sources/config.yaml
     runHook postBuild
   '';
 
