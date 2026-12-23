From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/47] argocd: fix appending to ldflags array
Date: Wed, 23 Dec 2026 17:30:16 +0000
Message-ID: <606552.patch.9b1dfa760e2c@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/9b1dfa760e2c7526d2934d1a0c1d9adde6f2bb23
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argocd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index 7d9e82ace278..aded499a4563 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -87,7 +87,7 @@ buildGoModule (finalAttrs: {
   prePatch = ''
     export KUBECTL_VERSION=$(go list -m -f '{{.Version}}' k8s.io/kubectl)
     echo using $KUBECTL_VERSION
-    ldflags="''${ldflags} -X github.com/argoproj/argo-cd/v3/common.kubectlVersion=''${KUBECTL_VERSION}"
+    ldflags+=("-X github.com/argoproj/argo-cd/v3/common.kubectlVersion=''${KUBECTL_VERSION}")
   '';
   installPhase = ''
     runHook preInstall
