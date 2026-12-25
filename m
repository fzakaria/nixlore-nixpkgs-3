From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-error-reporting: set pytest-asyncio fixture loop scope
Date: Fri, 25 Dec 2026 21:47:51 +0000
Message-ID: <607410.patch.e07af6b2c2d8@nixpkgs.nixlore.dev>
In-Reply-To: <607410@nixpkgs.nixlore.dev>
References: <607410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607410/commits/e07af6b2c2d849557f471a23d013419204c6a794
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set pytest-asyncio fixture loop scope explicitly.

Assisted-by: Devin SWE-2.1
---
 .../python-modules/google-cloud-error-reporting/default.nix     | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
index 623e62a8898e..593271c0b1af 100644
--- a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
+++ b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
@@ -60,6 +60,8 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  pytestFlags = [ "-oasyncio_default_fixture_loop_scope=fixture-scope" ];
+
   disabledTests = [
     # Tests require credentials
     "test_report_error_event"
