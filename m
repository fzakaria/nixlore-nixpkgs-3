From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.onkyo-eiscp: drop
Date: Fri, 25 Dec 2026 01:11:17 +0000
Message-ID: <607097.patch.692ea564a043@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/692ea564a04323bd6ef9e80cad3560bbeaf3835e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onkyo-eiscp/default.nix    | 31 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/onkyo-eiscp/default.nix

diff --git a/pkgs/development/python-modules/onkyo-eiscp/default.nix b/pkgs/development/python-modules/onkyo-eiscp/default.nix
deleted file mode 100644
index 5e59a60a41d6..000000000000
--- a/pkgs/development/python-modules/onkyo-eiscp/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  docopt,
-  netifaces,
-}:
-
-buildPythonPackage rec {
-  pname = "onkyo-eiscp";
-  version = "1.2.7";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-dhq7FsZUoRNnY7kn0JQXTUHygoCeROoyzUfhmd152ck=";
-  };
-
-  propagatedBuildInputs = [
-    docopt
-    netifaces
-  ];
-
-  meta = {
-    description = "Control Onkyo receivers over ethernet";
-    mainProgram = "onkyo";
-    homepage = "https://github.com/miracle2k/onkyo-eiscp";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f742174eb32e..a7a30392ac85 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -559,6 +559,7 @@ mapAliases {
   objax = throw "objax has been removed because the upstream project was archived."; # Added 2025-10-04
   ocrmypdf_16 = throw "'ocrmypdf_16' was removed because paperless-ngx no longer uses it"; # Added 2026-07-23
   ofxclient = throw "ofxclient has been removed as upstream has been unmaintained for 6 years"; # Added 2025-08-26
+  onkyo-eiscp = throw "'onkyo-eiscp' was removed because Home Assistant now uses 'aioonkyo'"; # added 2026-12-24
   openai-triton = throw "'openai-triton' has been renamed to/replaced by 'triton'"; # Converted to throw 2025-10-29
   openai-triton-bin = throw "'openai-triton-bin' has been renamed to/replaced by 'triton-bin'"; # Converted to throw 2025-10-29
   openai-triton-cuda = throw "'openai-triton-cuda' has been renamed to/replaced by 'triton-cuda'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f82865e21548..2ae8e74db3d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12767,8 +12767,6 @@ self: super: with self; {
 
   onigurumacffi = callPackage ../development/python-modules/onigurumacffi { };
 
-  onkyo-eiscp = callPackage ../development/python-modules/onkyo-eiscp { };
-
   online-judge-api-client = callPackage ../development/python-modules/online-judge-api-client { };
 
   online-judge-tools = callPackage ../development/python-modules/online-judge-tools { };
