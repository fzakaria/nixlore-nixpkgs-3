From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/76] python3Packages.nemo-relay: disable incompatible langchain-core test
Date: Thu, 19 Nov 2026 16:45:19 +0000
Message-ID: <590520.patch.faba0aae32aa@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/faba0aae32aaf7a33588a206c538b8df00127cd3
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nemo-relay/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
index 413567dba678..ec923bd22f46 100644
--- a/pkgs/development/python-modules/nemo-relay/default.nix
+++ b/pkgs/development/python-modules/nemo-relay/default.nix
@@ -122,6 +122,11 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.langchain;
 
+  disabledTests = [
+    # Incompatible output from langchain 1.9+
+    "test_on_chain_end_prepares_command_outputs"
+  ];
+
   disabledTestPaths = [
     # wants to call uv
     "python/tests/plugin/test_package_build.py::test_sdist_rebuilds_worker_bindings_without_checked_in_codegen"
