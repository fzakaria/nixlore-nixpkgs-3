From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yeelight: relax flit-core bound
Date: Tue, 29 Dec 2026 02:05:10 +0000
Message-ID: <608777.patch.58365a5e5bd3@nixpkgs.nixlore.dev>
In-Reply-To: <608777@nixpkgs.nixlore.dev>
References: <608777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608777/commits/58365a5e5bd33525f3646cfba978f60d3d08e1a8
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking #607761
---
 pkgs/development/python-modules/yeelight/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/yeelight/default.nix b/pkgs/development/python-modules/yeelight/default.nix
index 033e7761114c..4f3c49eee1c6 100644
--- a/pkgs/development/python-modules/yeelight/default.nix
+++ b/pkgs/development/python-modules/yeelight/default.nix
@@ -20,6 +20,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   build-system = [ flit-core ];
+  pythonRelaxBuildSystem = [ "flit-core" ];
 
   dependencies = [ ifaddr ];
 
