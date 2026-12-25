From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.hydrawiser: drop
Date: Fri, 25 Dec 2026 01:11:09 +0000
Message-ID: <607097.patch.3544c592dcc3@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/3544c592dcc38c3672945a02d73d5a208e6f875b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hydrawiser/default.nix     | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/hydrawiser/default.nix

diff --git a/pkgs/development/python-modules/hydrawiser/default.nix b/pkgs/development/python-modules/hydrawiser/default.nix
deleted file mode 100644
index 5fe4ee598b36..000000000000
--- a/pkgs/development/python-modules/hydrawiser/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytest-asyncio,
-  pytest-cov-stub,
-  pytestCheckHook,
-  requests,
-  requests-mock,
-}:
-
-buildPythonPackage rec {
-  pname = "hydrawiser";
-  version = "0.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "ptcryan";
-    repo = "hydrawiser";
-    rev = "v${version}";
-    hash = "sha256-sklY+TPM0DOiHHGCILbMlpbKgSkGKSko6+G0felXMJg=";
-  };
-
-  propagatedBuildInputs = [ requests ];
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytest-cov-stub
-    pytestCheckHook
-    requests
-    requests-mock
-  ];
-
-  pythonImportsCheck = [ "hydrawiser" ];
-
-  meta = {
-    description = "Python library for Hydrawise API";
-    homepage = "https://github.com/ptcryan/hydrawiser";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7c380cc9a8d4..d9c64b7059c1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -395,6 +395,7 @@ mapAliases {
   homepluscontrol = throw "'homepluscontrol' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   howdoi = throw "'howdoi' has been removed as it was unmaintained upstream"; # Added 2026-04-19
   HTSeq = throw "'HTSeq' has been renamed to/replaced by 'htseq'"; # Converted to throw 2025-10-29
+  hydrawiser = throw "'hydrawiser' was removed because Home Assistant now uses 'pydrawise'"; # added 2026-12-24
   hypothesis_6_136 = throw "'hypothesis_6_136' has been removed as it's not needed anymore"; # Added 2026-08-26
   i-pi = ipi; # added 2026-11-25
   ibmiotf = throw "'ibmiotf' has been removed as it was unmaintained upstream and the corresponding home-assistant integration was removed"; # Added 2026-05-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0faf860085f..257be6836f04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8263,8 +8263,6 @@ self: super: with self; {
 
   hydra-joblib-launcher = callPackage ../development/python-modules/hydra-joblib-launcher { };
 
-  hydrawiser = callPackage ../development/python-modules/hydrawiser { };
-
   hydrogram = callPackage ../development/python-modules/hydrogram { };
 
   hydropeak-opendata = callPackage ../development/python-modules/hydropeak-opendata { };
