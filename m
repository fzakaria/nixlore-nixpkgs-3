From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecfg: enable structuredAttrs
Date: Mon, 21 Dec 2026 00:33:10 +0000
Message-ID: <605275.patch.66aa601f536a@nixpkgs.nixlore.dev>
In-Reply-To: <605275@nixpkgs.nixlore.dev>
References: <605275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605275/commits/66aa601f536a4b5af37568445b9a81823ec0d563
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubecfg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ku/kubecfg/package.nix b/pkgs/by-name/ku/kubecfg/package.nix
index c5da54e85b56..108c1c3b6354 100644
--- a/pkgs/by-name/ku/kubecfg/package.nix
+++ b/pkgs/by-name/ku/kubecfg/package.nix
@@ -36,6 +36,8 @@ buildGoModule (finalAttrs: {
       --zsh  <($out/bin/kubecfg completion --shell=zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tool for managing Kubernetes resources as code";
     mainProgram = "kubecfg";
