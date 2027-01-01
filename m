From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mcp-nixos: 3.0.2 -> 3.2.5
Date: Fri, 01 Jan 2027 22:54:27 +0000
Message-ID: <610343.patch.942b18c618b2@nixpkgs.nixlore.dev>
In-Reply-To: <610343@nixpkgs.nixlore.dev>
References: <610343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610343/commits/942b18c618b273bcea8b2002a2d117e458cbfba9
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-nixos/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
index 549120f4b58f..23051cd4f17c 100644
--- a/pkgs/by-name/mc/mcp-nixos/package.nix
+++ b/pkgs/by-name/mc/mcp-nixos/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-nixos";
-  version = "3.0.2";
+  version = "3.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "utensils";
     repo = "mcp-nixos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dugBcQqUWItvuO3VYFANm/istcVwGilwzZ33cfaSW3g=";
+    hash = "sha256-BG+TqGo3BOGtP4AaA4nQCFXP0zjVoTBaLzAl9cPu188=";
   };
 
   build-system = [ python3Packages.hatchling ];
@@ -23,6 +23,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     requests
   ];
 
+  # tests/test_http.py binds localhost sockets
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     pytest-asyncio
