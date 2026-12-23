From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python3Packages.aiolibdatachannel: init at 2026-12-20
Date: Wed, 23 Dec 2026 16:08:18 +0000
Message-ID: <606534.patch.36963db9f818@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/36963db9f8188e359c74397cbf74e469e1a02d58
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160818.RjsN0BWVx--sjXeZHzVC3DhrmNATvaSEwOhmaRV-efg@z>

moves from music-assistant custom fork to official package
---
 .../aiolibdatachannel/default.nix             | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiolibdatachannel/default.nix

diff --git a/pkgs/development/python-modules/aiolibdatachannel/default.nix b/pkgs/development/python-modules/aiolibdatachannel/default.nix
new file mode 100644
index 000000000000..6b4c0027d0ba
--- /dev/null
+++ b/pkgs/development/python-modules/aiolibdatachannel/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  cmake,
+  fetchPypi,
+  nanobind,
+  ninja,
+  openssl,
+  pytest-asyncio,
+  pytestCheckHook,
+  scikit-build-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiolibdatachannel";
+  version = "2026.12.20";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-2lsyEdu5jLltpZATsEs11XPyYNe1D15CD0bieAt/XTk=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools-scm>=8,<9",' "" \
+      --replace-fail 'metadata.version.provider = "scikit_build_core.metadata.setuptools_scm"' "" \
+      --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'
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
index 3415f2132354..eb735810efdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -430,6 +430,8 @@ self: super: with self; {
 
   aiokem = callPackage ../development/python-modules/aiokem { };
 
+  aiolibdatachannel = callPackage ../development/python-modules/aiolibdatachannel { };
+
   aiolibrenms = callPackage ../development/python-modules/aiolibrenms { };
 
   aiolibresync = callPackage ../development/python-modules/aiolibresync { };
