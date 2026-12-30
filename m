From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.emmiai-noether: skip failing tests
Date: Wed, 30 Dec 2026 14:39:43 +0000
Message-ID: <609458.patch.07682646043f@nixpkgs.nixlore.dev>
In-Reply-To: <609458@nixpkgs.nixlore.dev>
References: <609458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609458/commits/07682646043f8119d7fd6f9fc5b3cf6ae4653e0f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 59c3f076ca73a1dc4a86d211bdab2541b961cb1f)
---
 pkgs/development/python-modules/emmiai-noether/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/emmiai-noether/default.nix b/pkgs/development/python-modules/emmiai-noether/default.nix
index 9f8649dddf01..3222d8c3fdfe 100644
--- a/pkgs/development/python-modules/emmiai-noether/default.nix
+++ b/pkgs/development/python-modules/emmiai-noether/default.nix
@@ -100,6 +100,12 @@ buildPythonPackage (finalAttrs: {
     "test_total_cpu_count_mac"
     "test_total_cpu_count_windows"
 
+    # pytest 9.2.0 tries to iterate over 0-d tensors in pytest.approx
+    "test_get_model_state_dict"
+
+    # pydantic 2.14 preserves OrderedDict, so yaml.dump emits tags that yaml.safe_load cannot parse
+    "test_save_resolved"
+
     # Numerical precision assertion errors since torch was updated to 2.12.0
     # AssertionError: Output is not as expected
     "test_ab_upt_determinism_regression_check"
