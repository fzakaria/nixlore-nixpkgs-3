From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.luigi: fix build
Date: Sun, 27 Dec 2026 04:03:04 +0000
Message-ID: <607894.patch.ed2f0bcf39d8@nixpkgs.nixlore.dev>
In-Reply-To: <607894@nixpkgs.nixlore.dev>
References: <607894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607894/commits/ed2f0bcf39d8859648d1c4acd718416e78f48e52
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/luigi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/luigi/default.nix b/pkgs/development/python-modules/luigi/default.nix
index 9dbb19fe1ab9..65b228e7a284 100644
--- a/pkgs/development/python-modules/luigi/default.nix
+++ b/pkgs/development/python-modules/luigi/default.nix
@@ -27,7 +27,10 @@ buildPythonPackage (finalAttrs: {
     hatch-fancy-pypi-readme
   ];
 
-  pythonRelaxDeps = [ "tenacity" ];
+  pythonRelaxDeps = [
+    "python-dateutil"
+    "tenacity"
+  ];
 
   dependencies = [
     python-dateutil
