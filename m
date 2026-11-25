From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tomlkit: add cattrs to passthru.tests
Date: Wed, 25 Nov 2026 22:44:08 +0000
Message-ID: <593327.patch.0f4f7dac6b41@nixpkgs.nixlore.dev>
In-Reply-To: <593327@nixpkgs.nixlore.dev>
References: <593327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593327/commits/0f4f7dac6b41215353bda14f1f31c0b59857f2d6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125224408.Vv24I0RY9p2WvWB4xVLL71PXUT_aDEHu6NufiDmo0MI@z>

---
 pkgs/development/python-modules/tomlkit/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
index 17bd6c03233a..7df983bc93cb 100644
--- a/pkgs/development/python-modules/tomlkit/default.nix
+++ b/pkgs/development/python-modules/tomlkit/default.nix
@@ -11,6 +11,7 @@
   pyyaml,
 
   # passthru.tests
+  cattrs,
   remarshal,
   tomlkit,
 }:
@@ -38,7 +39,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "tomlkit" ];
 
   passthru.tests = {
-    inherit remarshal;
+    inherit cattrs remarshal;
     pytest = tomlkit.overrideAttrs { doCheck = true; };
   };
 
