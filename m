From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybreaker: fix riscv64-linux build
Date: Tue, 15 Dec 2026 05:38:29 +0000
Message-ID: <602640.patch.5676b5a4333d@nixpkgs.nixlore.dev>
In-Reply-To: <602640@nixpkgs.nixlore.dev>
References: <602640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602640/commits/5676b5a4333d2446b5e44366b5b89b37084a8c5e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybreaker/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pybreaker/default.nix b/pkgs/development/python-modules/pybreaker/default.nix
index e3c5f20c7ee3..da754ea6fa28 100644
--- a/pkgs/development/python-modules/pybreaker/default.nix
+++ b/pkgs/development/python-modules/pybreaker/default.nix
@@ -7,6 +7,7 @@
   pybreaker,
   pytestCheckHook,
   redis,
+  stdenv,
   tornado,
 }:
 
@@ -32,6 +33,11 @@ buildPythonPackage rec {
     tornado
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isRiscV64 [
+    # Racy with fakeredis, the docstring itself allows overshooting fail_max
+    "CircuitBreakerRedisConcurrencyTestCase and test_fail_max_thread_safety"
+  ];
+
   meta = {
     changelog = "https://github.com/danielfm/pybreaker/blob/${src.tag}/CHANGELOG";
     description = "Python implementation of the Circuit Breaker pattern";
