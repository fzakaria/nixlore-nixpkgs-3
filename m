From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: expose the runtime packages in passthru
Date: Mon, 21 Dec 2026 11:59:08 +0000
Message-ID: <605475.patch.ab67380eb6bc@nixpkgs.nixlore.dev>
In-Reply-To: <605475@nixpkgs.nixlore.dev>
References: <605475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605475/commits/ab67380eb6bc5300d2386d2214014875d0630a20
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/t3/t3code/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 2391b3c2f315..1764478625f8 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -97,6 +97,7 @@ symlinkJoin {
   '';
 
   passthru = {
+    inherit runtimePackages;
     unwrapped = t3code-unwrapped;
     resourceMonitor = t3code-resource-monitor;
   }
