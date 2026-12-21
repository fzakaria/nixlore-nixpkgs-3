From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] brutespray: allow local networking on darwin
Date: Mon, 21 Dec 2026 12:55:40 +0000
Message-ID: <605512.patch.8cf784539e2b@nixpkgs.nixlore.dev>
In-Reply-To: <605512@nixpkgs.nixlore.dev>
References: <605512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605512/commits/8cf784539e2b45e65302805a0235be2e55e24449
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/br/brutespray/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/br/brutespray/package.nix b/pkgs/by-name/br/brutespray/package.nix
index 35e5cbbb1983..558618ae6099 100644
--- a/pkgs/by-name/br/brutespray/package.nix
+++ b/pkgs/by-name/br/brutespray/package.nix
@@ -31,6 +31,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Tool to do brute-forcing from Nmap output";
     homepage = "https://github.com/x90skysn3k/brutespray";
