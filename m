From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resvg-py: 0.5.0 -> 0.6.0
Date: Mon, 28 Dec 2026 19:56:48 +0000
Message-ID: <608635.patch.af32ec1de41c@nixpkgs.nixlore.dev>
In-Reply-To: <608635@nixpkgs.nixlore.dev>
References: <608635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608635/commits/af32ec1de41c2ea105a2838d092589881862ec66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/resvg-py/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/resvg-py/default.nix b/pkgs/development/python-modules/resvg-py/default.nix
index 71962f5f4b87..2018b7ea0cf6 100644
--- a/pkgs/development/python-modules/resvg-py/default.nix
+++ b/pkgs/development/python-modules/resvg-py/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resvg-py";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "baseplate-admin";
     repo = "resvg-py";
     tag = finalAttrs.version;
-    hash = "sha256-MhHcI39CcaMP7a96jlMno+8/qs2tcmptEAXFQayRF18=";
+    hash = "sha256-RcxThUkIMTjiEzSyuzeCKhOO1QfQjYqNQEsqkR8O1Y0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-jRWcdtSSoXAqIJeXk6a4G440bP+ESV/sztsSfUv4+po=";
+    hash = "sha256-yzaWVxxWzzBxE5zZi8fvrVBEYLmazQVx2mkkumar3pU=";
   };
 
   build-system = [
