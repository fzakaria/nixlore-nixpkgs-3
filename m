From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysqlrecon: fix build
Date: Sun, 27 Dec 2026 04:01:30 +0000
Message-ID: <607889.patch.80201e29d5d1@nixpkgs.nixlore.dev>
In-Reply-To: <607889@nixpkgs.nixlore.dev>
References: <607889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607889/commits/80201e29d5d115322900e4c4aa15de80255a45a9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/py/pysqlrecon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/py/pysqlrecon/package.nix b/pkgs/by-name/py/pysqlrecon/package.nix
index 273c8c7f14c4..5ec065c866f5 100644
--- a/pkgs/by-name/py/pysqlrecon/package.nix
+++ b/pkgs/by-name/py/pysqlrecon/package.nix
@@ -23,6 +23,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "impacket"
+    "pycryptodome"
     "rich"
     "typer"
   ];
