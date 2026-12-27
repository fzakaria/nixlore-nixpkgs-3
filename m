From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iredis: fix build
Date: Sun, 27 Dec 2026 04:03:13 +0000
Message-ID: <607895.patch.884800420f47@nixpkgs.nixlore.dev>
In-Reply-To: <607895@nixpkgs.nixlore.dev>
References: <607895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607895/commits/884800420f477b2be833ed888e4aa30bacd33210
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ir/iredis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ir/iredis/package.nix b/pkgs/by-name/ir/iredis/package.nix
index 698ae6d625c8..6a2558d08038 100644
--- a/pkgs/by-name/ir/iredis/package.nix
+++ b/pkgs/by-name/ir/iredis/package.nix
@@ -20,6 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "packaging"
+    "python-dateutil"
     "redis"
   ];
 
