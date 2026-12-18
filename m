From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.aioquic_1_2: drop
Date: Fri, 18 Dec 2026 20:38:33 +0000
Message-ID: <604391.patch.f3a8216ef02c@nixpkgs.nixlore.dev>
In-Reply-To: <604391@nixpkgs.nixlore.dev>
References: <604391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604391/commits/f3a8216ef02c9a81419e6877357e2e5f02bdcab2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioquic_1_2/default.nix    | 60 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 62 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aioquic_1_2/default.nix

diff --git a/pkgs/development/python-modules/aioquic_1_2/default.nix b/pkgs/development/python-modules/aioquic_1_2/default.nix
deleted file mode 100644
index 7454d75db91f..000000000000
--- a/pkgs/development/python-modules/aioquic_1_2/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  certifi,
-  cryptography,
-  fetchFromGitHub,
-  mitmproxy,
-  openssl,
-  pylsqpack,
-  pyopenssl,
-  pytestCheckHook,
-  setuptools,
-  service-identity,
-}:
-
-buildPythonPackage rec {
-  pname = "aioquic";
-  version = "1.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "aiortc";
-    repo = "aioquic";
-    tag = version;
-    hash = "sha256-SAgE/p4x0utaAxfaS6Lt6/JZYPLvBNmQbxc2Yiw/8os=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    certifi
-    cryptography
-    pylsqpack
-    pyopenssl
-    service-identity
-  ];
-
-  buildInputs = [ openssl ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # QUIC needs UDP/multicast not available in sandbox.
-    "test_connect_and_serve_ipv4"
-  ];
-
-  pythonImportsCheck = [ "aioquic" ];
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = {
-    description = "Implementation of QUIC and HTTP/3";
-    homepage = "https://github.com/aiortc/aioquic";
-    changelog = "https://github.com/aiortc/aioquic/blob/${version}/docs/changelog.rst";
-    license = lib.licenses.bsd3;
-    # This package will be dropped as soon as mitmproxy supports a newer version, unless someone else steps up
-    inherit (mitmproxy.meta) maintainers;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 53aefe3ff38d..4660981113fa 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -84,6 +84,7 @@ mapAliases {
   ailment = throw "'ailment' has been merged into 'angr'"; # Added 2026-08-20
   aioinflux = throw "'aioinflux' was removed because it is abandoned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
+  aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
   aiosenz = throw "aiosenz was removed because Home Assistant switched to pysenz"; # added 2025-12-29
   aioshutil = throw "'aioshutil' was removed because uiprotect no longer depends on it"; # added 2026-02-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8ac245d218ef..4afddb6aa6c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -528,8 +528,6 @@ self: super: with self; {
 
   aioquic = callPackage ../development/python-modules/aioquic { };
 
-  aioquic_1_2 = callPackage ../development/python-modules/aioquic_1_2 { };
-
   aioraven = callPackage ../development/python-modules/aioraven { };
 
   aiorecollect = callPackage ../development/python-modules/aiorecollect { };
