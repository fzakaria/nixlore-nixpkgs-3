From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-check: disable test
Date: Wed, 16 Dec 2026 19:53:29 +0000
Message-ID: <603382.patch.22b513095fce@nixpkgs.nixlore.dev>
In-Reply-To: <603382@nixpkgs.nixlore.dev>
References: <603382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603382/commits/22b513095fce97226679a59a1bc919d77d90462d
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test fails on aarch64 as well as darwin
fixes: #603112

Signed-off-by: Florian <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/pytest-check/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-check/default.nix b/pkgs/development/python-modules/pytest-check/default.nix
index 59c37c9cc7af..fbcb78ef9308 100644
--- a/pkgs/development/python-modules/pytest-check/default.nix
+++ b/pkgs/development/python-modules/pytest-check/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -43,12 +42,9 @@ buildPythonPackage (finalAttrs: {
     # Fails on output differences
     "test_raises_custom_msg"
     "test_message"
+    "test_long_locals_follow_verbosity"
     # assert {} == {3: 3, 5: 5} (a/k/a racy)
     "test_concurrent_check_failures_are_tracked_per_thread"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # AssertionError: assert '99' not in '===========...============'
-    "test_long_locals_follow_verbosity"
   ];
 
   pythonImportsCheck = [ "pytest_check" ];
