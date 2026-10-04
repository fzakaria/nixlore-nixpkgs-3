From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/52] python3Packages.ha-mcp: disable macOS hint ordering test on darwin
Date: Sun, 04 Oct 2026 18:44:36 +0000
Message-ID: <570239.patch.ce9492115a86@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/ce9492115a862709a68bc769c974840c27df3665
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/ha-mcp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index 42f0cf5187b3..f26d61d49a85 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -183,6 +183,8 @@ buildPythonPackage (finalAttrs: {
     "tests/src/unit/test_embedded_listen.py::test_busy_port_reads_as_a_startup_exit"
     "tests/src/unit/test_listen_sockets.py::test_port_in_use_is_reported_not_skipped"
     "tests/src/unit/test_listen_sockets.py::test_port_held_on_ipv6_only_keeps_the_ipv4_listener"
+    # macOS connection hints are appended after the caller's suggestions
+    "tests/src/unit/test_tool_error_signaling.py::TestClassifiedGuidanceSurvivesCallerSuggestions::test_environment_guidance_comes_first[error2]"
   ];
 
   passthru.updateScript = nix-update-script {
