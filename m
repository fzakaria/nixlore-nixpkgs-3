From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.google-maps-routing: drop
Date: Fri, 25 Dec 2026 01:11:05 +0000
Message-ID: <607097.patch.732674ad3341@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/732674ad3341aa6e2bb5aeca5b4721aa588c307c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-maps-routing/default.nix           | 62 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 64 deletions(-)
 delete mode 100644 pkgs/development/python-modules/google-maps-routing/default.nix

diff --git a/pkgs/development/python-modules/google-maps-routing/default.nix b/pkgs/development/python-modules/google-maps-routing/default.nix
deleted file mode 100644
index 0a69419bf169..000000000000
--- a/pkgs/development/python-modules/google-maps-routing/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  buildPythonPackage,
-  fetchFromGitHub,
-  gitUpdater,
-  google-api-core,
-  google-auth,
-  google-geo-type,
-  lib,
-  proto-plus,
-  protobuf,
-  pytest-asyncio,
-  pytestCheckHook,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "google-maps-routing";
-  version = "0.11.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "googleapis";
-    repo = "google-cloud-python";
-    tag = "google-maps-routing-v${version}";
-    hash = "sha256-b0FYupZU0ZNeIL9xJIqEXgg7ToRCQLjiswJ67YzX7OI=";
-  };
-
-  sourceRoot = "${src.name}/packages/google-maps-routing";
-
-  build-system = [ setuptools ];
-
-  pythonRelaxDeps = [
-    "protobuf"
-  ];
-
-  dependencies = [
-    google-api-core
-    google-auth
-    proto-plus
-    protobuf
-    google-geo-type
-  ]
-  ++ google-api-core.optional-dependencies.grpc;
-
-  pythonImportsCheck = [ "google.maps.routing_v2" ];
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  passthru.skipBulkUpdate = true; # picks wrong tag
-  passthru.updateScript = gitUpdater { rev-prefix = "google-maps-routing-v"; };
-
-  meta = {
-    changelog = "https://github.com/googleapis/google-cloud-python/blob/${src.tag}/packages/google-maps-routing/CHANGELOG.md";
-    description = "Google Maps Routing API client library";
-    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-maps-routing";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7ba76d8af006..5f87adf8c875 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -359,6 +359,7 @@ mapAliases {
   GitPython = throw "'GitPython' has been renamed to/replaced by 'gitpython'"; # Converted to throw 2025-10-29
   gitterpy = throw "'gitterpy' was removed. The service was migrated to Matrix"; # Added 2026-06-04
   google-cloud-iot = throw "google-cloud-iot has been removed, as it has been archived upstream in 2023"; # added 2026-11-07
+  google-maps-routing = throw "'google-maps-routing' was removed because Home Assistant now uses 'python-google-maps-routing-api'"; # added 2026-12-24
   google_api_python_client = throw "'google_api_python_client' has been renamed to/replaced by 'google-api-python-client'"; # Converted to throw 2025-10-29
   googleapis_common_protos = throw "'googleapis_common_protos' has been renamed to/replaced by 'googleapis-common-protos'"; # Converted to throw 2025-10-29
   gotrue = throw "'gotrue' has been replaced by 'supabase-auth'"; # Added 2026-03-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cbf8789327f6..5b15084f2356 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7286,8 +7286,6 @@ self: super: with self; {
 
   google-i18n-address = callPackage ../development/python-modules/google-i18n-address { };
 
-  google-maps-routing = callPackage ../development/python-modules/google-maps-routing { };
-
   google-nest-sdm = callPackage ../development/python-modules/google-nest-sdm { };
 
   google-pasta = callPackage ../development/python-modules/google-pasta { };
