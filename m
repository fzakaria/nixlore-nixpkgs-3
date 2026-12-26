From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.workos: 11.0.0 -> 11.1.1
Date: Sat, 26 Dec 2026 10:40:16 +0000
Message-ID: <607593.patch.29d940659ff3@nixpkgs.nixlore.dev>
In-Reply-To: <607593@nixpkgs.nixlore.dev>
References: <607593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607593/commits/29d940659ff349a38d2b8d2caf88c1a83f6469f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/workos/workos-python/blob/refs/tags/v11.1.1/CHANGELOG.md
---
 pkgs/development/python-modules/workos/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/workos/default.nix b/pkgs/development/python-modules/workos/default.nix
index 8dfda7193821..b11f677f26ee 100644
--- a/pkgs/development/python-modules/workos/default.nix
+++ b/pkgs/development/python-modules/workos/default.nix
@@ -14,16 +14,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "workos";
-  version = "11.0.0";
+  version = "11.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "workos";
     repo = "workos-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rJb/faj38HNA1tzqZ0MJsl04Ke/L1P+zjLAduCx1njc=";
+    hash = "sha256-Nxgg4BGx678gyqU9k5UNQV4L7UMKX2SFWpLS/Cn9UUk=";
   };
 
+  pythonRelaxDeps = [ "cryptography" ];
+
   build-system = [ uv-build ];
 
   dependencies = [
