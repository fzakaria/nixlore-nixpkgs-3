From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/88] python3Packages.ha-mcp: disable busy port tests on darwin
Date: Sun, 04 Oct 2026 18:43:53 +0000
Message-ID: <570239.patch.834be3d03e4c@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/834be3d03e4cf673fee1ffbdd928f265e5a67232
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/ha-mcp/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index 83e35abcda14..42f0cf5187b3 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   uv-build,
@@ -176,6 +177,12 @@ buildPythonPackage (finalAttrs: {
     "tests/src/unit/test_webhook_proxy_oauth_unified.py::test_dcr_register_rejects_deeply_nested_json"
     # error count is lightly different
     "tests/src/unit/test_bulk_device_control.py::TestRegisteredBulkToolCompatibility::test_mixed_schema_invalid_rows_are_reported_without_aborting"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # binding a port that is already in use succeeds on darwin
+    "tests/src/unit/test_embedded_listen.py::test_busy_port_reads_as_a_startup_exit"
+    "tests/src/unit/test_listen_sockets.py::test_port_in_use_is_reported_not_skipped"
+    "tests/src/unit/test_listen_sockets.py::test_port_held_on_ipv6_only_keeps_the_ipv4_listener"
   ];
 
   passthru.updateScript = nix-update-script {
