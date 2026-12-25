From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.aiohttp-sse: fix build
Date: Fri, 25 Dec 2026 17:04:19 +0000
Message-ID: <607301.patch.10eb97382b32@nixpkgs.nixlore.dev>
In-Reply-To: <607301@nixpkgs.nixlore.dev>
References: <607301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607301/commits/10eb97382b32a164d1e630b522a185315dd4621d
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp-sse/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp-sse/default.nix b/pkgs/development/python-modules/aiohttp-sse/default.nix
index 03f45343aa2a..f5181453ee07 100644
--- a/pkgs/development/python-modules/aiohttp-sse/default.nix
+++ b/pkgs/development/python-modules/aiohttp-sse/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  pytestFlags = [
+    "-oasyncio_default_fixture_loop_scope=function"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
