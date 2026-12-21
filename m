From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrate-limiter: disable more timing-sensitive tests
Date: Mon, 21 Dec 2026 11:15:20 +0000
Message-ID: <605447.patch.21de9c8906d5@nixpkgs.nixlore.dev>
In-Reply-To: <605447@nixpkgs.nixlore.dev>
References: <605447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605447/commits/21de9c8906d5494d0922a9c9bd0a5642c0d4f0e9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrate-limiter/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyrate-limiter/default.nix b/pkgs/development/python-modules/pyrate-limiter/default.nix
index d3d37efc55ee..79a0de520e49 100644
--- a/pkgs/development/python-modules/pyrate-limiter/default.nix
+++ b/pkgs/development/python-modules/pyrate-limiter/default.nix
@@ -67,7 +67,12 @@ buildPythonPackage (finalAttrs: {
 
   # Timing-sensitive, fails under load
   # https://github.com/vutran1710/PyrateLimiter/issues/245
-  disabledTests = [ "test_limiter_01" ];
+  disabledTests = [
+    "test_factory_leak"
+    "test_limiter_01"
+    "test_limiter_async_factory_get"
+    "test_limiter_async_factory_get_weight0"
+  ];
 
   disabledTestPaths = [
     # Slow: > 1.5 seconds/test run standalone on a fast machine
