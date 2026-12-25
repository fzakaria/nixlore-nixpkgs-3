From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] python3Packages.accelerate: 1.14.0 -> 1.16.0
Date: Fri, 25 Dec 2026 17:39:10 +0000
Message-ID: <607317.patch.6046527c87fc@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/6046527c87fc49e4940d2103078e8826c09656a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173910.9a9GANuUPdCJnUrVsWBnRodI7MkcAjdEhrmTxhHuxKA@z>

Diff: https://github.com/huggingface/accelerate/compare/v1.14.0...v1.16.0

Changelog: https://github.com/huggingface/accelerate/releases/tag/v1.16.0

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/accelerate/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index d24bb53c7297..4701a44e2fbb 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "accelerate";
-  version = "1.14.0";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "accelerate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dvixYS/j+ZiTpRjuo5q3jY6x9MrWWnpMJz3fuJoAYh0=";
+    hash = "sha256-N7TbEZviMYCqUd52hea0SzNQeSML58oazZlqt9XvdeU=";
   };
 
   build-system = [ setuptools ];
@@ -129,10 +129,6 @@ buildPythonPackage (finalAttrs: {
     # RuntimeError: 'accelerate-launch /nix/store/a7vhm7b74a7bmxc35j26s9iy1zfaqjs...
     "test_accelerate_test"
 
-    # torch.mps does not expose a module-level set_device; keep skipped until
-    # the upstream fix lands: https://github.com/huggingface/accelerate/pull/4028
-    "test_env_var_device"
-
     "test_init_trackers"
     "test_init_trackers"
     "test_log"
