From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rivalcfg: fix build by pinning flit-core to 3.x
Date: Fri, 25 Dec 2026 23:50:23 +0000
Message-ID: <607451.patch.c140c2e9d5dd@nixpkgs.nixlore.dev>
In-Reply-To: <607451@nixpkgs.nixlore.dev>
References: <607451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607451/commits/c140c2e9d5dd1ba50e6791373c76f2e2dcb17e23
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ri/rivalcfg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rivalcfg/package.nix b/pkgs/by-name/ri/rivalcfg/package.nix
index c9d3c7357b94..404348f9940b 100644
--- a/pkgs/by-name/ri/rivalcfg/package.nix
+++ b/pkgs/by-name/ri/rivalcfg/package.nix
@@ -16,7 +16,7 @@ python3Packages.buildPythonPackage rec {
     sha256 = "sha256-MUbt8beVG6UjpLFqxGC8nTaSswvHN3PJ/jE28BBL8bs=";
   };
 
-  build-system = with python3Packages; [ flit-core ];
+  build-system = with python3Packages; [ flit-core_3 ];
 
   dependencies = with python3Packages; [
     hidapi
