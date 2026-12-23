From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.aiolibdatachannel: init at 2026.12.20
Date: Wed, 23 Dec 2026 21:52:54 +0000
Message-ID: <606664.patch.d3b281bd1c3b@nixpkgs.nixlore.dev>
In-Reply-To: <606664@nixpkgs.nixlore.dev>
References: <606664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606664/commits/d3b281bd1c3be4511150c61e8395c2f77d5b1ebb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223215254.FBbv9eY4MH4RPjC2LV29dj_8rPOa0wUDN6BfX4xiKe8@z>

---
 .../mu/music-assistant/aiolibdatachannel.nix  | 80 ------------------
 pkgs/by-name/mu/music-assistant/package.nix   |  3 -
 .../aiolibdatachannel/default.nix             | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 83 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix
 create mode 100644 pkgs/development/python-modules/aiolibdatachannel/default.nix

diff --git a/pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix b/pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix
deleted file mode 100644
index 6557c4f3a091..000000000000
--- a/pkgs/by-name/mu/music-assistant/aiolibdatachannel.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  cmake,
-  fetchFromGitHub,
-  music-assistant,
-  nanobind,
-  ninja,
-  openssl,
-  pytest-asyncio,
-  pytestCheckHook,
-  scikit-build-core,
-  setuptools-scm,
-}:
-
-buildPythonPackage {
-  pname = "aiolibdatachannel";
-  version = "2026.5.22-unstable-2026-07-23";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "music-assistant";
-    repo = "aiolibdatachannel";
-    # feat/certpem-testdrive branch
-    rev = "950e7f0fef33000e701bae48e4872913cebbcc9a";
-    fetchSubmodules = true;
-    hash = "sha256-y9tnlAQK+BAfXxy7sdNpxA5jOukMw+XkYEwPBj0JZC4=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'setuptools-scm>=8,<9' 'setuptools-scm>=8' \
-      --replace-fail 'dynamic = ["version"]' 'version = "2026.5.22"'
-  '';
-
-  env.AIOLIB_REQUIRE_NATIVE = "1";
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  build-system = [
-    nanobind
-    scikit-build-core
-    setuptools-scm
-  ];
-
-  buildInputs = [
-    openssl
-  ];
-
-  preCheck = ''
-    rm -r aiolibdatachannel
-  '';
-
-  nativeCheckInputs = [
-    openssl
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  disabledTestPaths = [
-    # require local networking
-    "tests/test_async_iterators.py::test_ice_candidates_terminates_on_gathering_complete"
-    "tests/test_events.py::test_events_emits_expected_types_during_gathering"
-    "tests/test_loopback.py::test_loopback_datachannel"
-  ];
-
-  pythonImportsCheck = [ "aiolibdatachannel" ];
-
-  meta = {
-    description = "asyncio-friendly Python wrapper for libdatachannel (WebRTC Data Channels)";
-    homepage = "https://github.com/music-assistant/aiolibdatachannel/tree/feat/certpem-testdrive";
-    license = lib.licenses.mpl20;
-    inherit (music-assistant.meta) maintainers;
-  };
-}
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 42838ab20d7b..8ddfd9f7cddb 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -16,9 +16,6 @@
 let
   pythonPackages = python3Packages.overrideScope (
     final: prev: {
-      # TODO: package properly when no longer using a fork
-      aiolibdatachannel = final.callPackage ./aiolibdatachannel.nix { };
-
       fastmcp = final.fastmcp_4;
 
       fastmcp-slim = final.fastmcp-slim_4;
diff --git a/pkgs/development/python-modules/aiolibdatachannel/default.nix b/pkgs/development/python-modules/aiolibdatachannel/default.nix
new file mode 100644
index 000000000000..0c14d25fce29
--- /dev/null
+++ b/pkgs/development/python-modules/aiolibdatachannel/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  cmake,
+  fetchFromGitHub,
+  nanobind,
+  ninja,
+  openssl,
+  pytest-asyncio,
+  pytestCheckHook,
+  scikit-build-core,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiolibdatachannel";
+  version = "2026.12.20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "social-home-io";
+    repo = "aiolibdatachannel";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-/UL5QYToZDkCnIndIo4WPVSWekSMpbOFhe1iSFsvPdA=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'setuptools-scm>=8,<9' 'setuptools-scm>=8'
+  '';
+
+  env.AIOLIB_REQUIRE_NATIVE = "1";
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  build-system = [
+    nanobind
+    scikit-build-core
+    setuptools-scm
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  preCheck = ''
+    rm -r aiolibdatachannel
+  '';
+
+  nativeCheckInputs = [
+    openssl
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # require local networking
+    "tests/test_async_iterators.py::test_ice_candidates_terminates_on_gathering_complete"
+    "tests/test_callback_registration_deadlock.py::test_reregistering_callbacks_on_open_channel_does_not_deadlock"
+    "tests/test_events.py::test_events_emits_expected_types_during_gathering"
+    "tests/test_loopback.py::test_loopback_datachannel"
+    "tests/test_loopback.py::test_send_after_drain_below_threshold_does_not_hang"
+    "tests/test_loopback.py::test_send_input_types_round_trip"
+    "tests/test_persistent_certificate.py::test_supplied_certificate_is_used_for_the_connection"
+  ];
+
+  pythonImportsCheck = [ "aiolibdatachannel" ];
+
+  meta = {
+    description = "asyncio-friendly Python wrapper for libdatachannel (WebRTC Data Channels)";
+    homepage = "https://github.com/social-home-io/aiolibdatachannel";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b4ee251ea11a..370d23ece217 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -430,6 +430,8 @@ self: super: with self; {
 
   aiokem = callPackage ../development/python-modules/aiokem { };
 
+  aiolibdatachannel = callPackage ../development/python-modules/aiolibdatachannel { };
+
   aiolibrenms = callPackage ../development/python-modules/aiolibrenms { };
 
   aiolibresync = callPackage ../development/python-modules/aiolibresync { };
