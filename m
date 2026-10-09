From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqwest: 0.14.0 -> 0.16.0
Date: Fri, 09 Oct 2026 08:04:59 +0000
Message-ID: <572042.patch.2cf33e9368da@nixpkgs.nixlore.dev>
In-Reply-To: <572042@nixpkgs.nixlore.dev>
References: <572042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572042/commits/2cf33e9368da9449211cb214045a3c61542db0c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqwest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyqwest/default.nix b/pkgs/development/python-modules/pyqwest/default.nix
index d3ba45fca856..db1b4256edde 100644
--- a/pkgs/development/python-modules/pyqwest/default.nix
+++ b/pkgs/development/python-modules/pyqwest/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyqwest";
-  version = "0.14.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "curioswitch";
     repo = "pyqwest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Cqp6+mWAg0CqVPySqRqqy1/NXDHjTtzcZnts1KHoi8=";
+    hash = "sha256-9Fz8W7IbxNyTIyLNq2xIds8dNiFkk0gVRgpIQxx9osk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-JS/E56sIH8QvXsJu+eLXu7y4ZkFjn73SGgW04IZlX2w=";
+    hash = "sha256-dDotD6ry7Ql6dV6fhJss8LBV5dIsZuEInc2cn2oQphw=";
   };
 
   # reqwest' http3 feature refuses to compile without these cfgs, which upstream
