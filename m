From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lark-oapi: 1.9.0 -> 1.12.0
Date: Sat, 02 Jan 2027 13:11:21 +0000
Message-ID: <610546.patch.373bd6da2380@nixpkgs.nixlore.dev>
In-Reply-To: <610546@nixpkgs.nixlore.dev>
References: <610546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610546/commits/373bd6da2380d3527f54738f9d6a032285473da6
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lark-oapi/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
index 20f2f47ec78b..3b248157d30a 100644
--- a/pkgs/development/python-modules/lark-oapi/default.nix
+++ b/pkgs/development/python-modules/lark-oapi/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lark-oapi";
-  version = "1.9.0";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "larksuite";
     repo = "oapi-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FX4ECfBS7DIABKxmDliC+0KHhcU3QI6rpklDWVEGX20=";
+    hash = "sha256-w4PD2HoE9+rswKnBNn17z+PQOuw7gRBG7p5QlLxMp1U=";
   };
 
   build-system = [ setuptools ];
@@ -42,6 +42,10 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  # test/test_sse.py starts a local HTTP server on 127.0.0.1;
+  # the Darwin sandbox denies local networking without this flag.
+  __darwinAllowLocalNetworking = true;
+
   # stop() doesn't cancel the in-flight bot identity fetch,
   # so start() can block for up to 10s while the test only waits 2s.
   # https://github.com/larksuite/oapi-sdk-python/issues/159
