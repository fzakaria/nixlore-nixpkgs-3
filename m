From: "shimun" <shimun@shimun.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etebase: update to 0.32.0
Date: Thu, 17 Dec 2026 18:29:53 +0000
Message-ID: <603878.patch.47be2a508b81@nixpkgs.nixlore.dev>
In-Reply-To: <603878@nixpkgs.nixlore.dev>
References: <603878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603878/commits/47be2a508b81ff35009b70f22cc44b7112b29fd3
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/etebase/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/etebase/default.nix b/pkgs/development/python-modules/etebase/default.nix
index 6eb1c584e54f..e9fb3774f3c1 100644
--- a/pkgs/development/python-modules/etebase/default.nix
+++ b/pkgs/development/python-modules/etebase/default.nix
@@ -16,22 +16,24 @@
 
 buildPythonPackage rec {
   pname = "etebase";
-  version = "0.31.8";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "etesync";
     repo = "etebase-py";
     rev = "v${version}";
-    hash = "sha256-V2mQAYIPyDRQMfT0af2mpKfWXAtnJpRmY5qG1hj2dF4=";
+    hash = "sha256-fC/9SFWTtKz9ZxCIPNchriPGyTzTT+iyMPYQ2fmWsjk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-e7KNysHeZvHLttHKvG//uP5ebIsUiW0uwXsASVpWh58=";
+    hash = "sha256-zlfhTrAt3hZ5S3SJRZD1BgFAUDk0iXMLak78VPSoQks=";
   };
 
   pyproject = true;
 
+  build-system = [ rustPlatform.maturinBuildHook ];
+
   nativeBuildInputs = [
     pkg-config
     rustfmt
