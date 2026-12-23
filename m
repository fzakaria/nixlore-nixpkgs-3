From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/47] telepresence2: fix appending to ldflags array
Date: Wed, 23 Dec 2026 17:30:21 +0000
Message-ID: <606552.patch.158244615eab@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/158244615eab5d1009d3e49ad858e64c42dcb605
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telepresence2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/telepresence2/package.nix b/pkgs/by-name/te/telepresence2/package.nix
index f325be81d938..40789605705c 100644
--- a/pkgs/by-name/te/telepresence2/package.nix
+++ b/pkgs/by-name/te/telepresence2/package.nix
@@ -70,7 +70,7 @@ buildGoModule rec {
 
   preConfigure = ''
     HELM_VERSION=$(go mod edit -json | jq -r '.Require[] | select(.Path == "helm.sh/helm/v3") | .Version')
-    ldflags="$ldflags -X github.com/telepresenceio/telepresence/v2/pkg/version.HelmVersion=$HELM_VERSION"
+    ldflags+=("-X github.com/telepresenceio/telepresence/v2/pkg/version.HelmVersion=$HELM_VERSION")
   '';
 
   # cgofuse hardcodes -I/usr/include/fuse3 for its #include <fuse.h>, and
