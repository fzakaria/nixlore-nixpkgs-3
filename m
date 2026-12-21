From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.jsonrpc-async: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:08:35 +0000
Message-ID: <605523.patch.a1d5972c70ae@nixpkgs.nixlore.dev>
In-Reply-To: <605523@nixpkgs.nixlore.dev>
References: <605523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605523/commits/a1d5972c70ae9b095afd2a5fd0f3c227a6ef507d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/jsonrpc-async/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jsonrpc-async/default.nix b/pkgs/development/python-modules/jsonrpc-async/default.nix
index 5752a80ca579..55259ebbe28a 100644
--- a/pkgs/development/python-modules/jsonrpc-async/default.nix
+++ b/pkgs/development/python-modules/jsonrpc-async/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage (finalAttrs: {
     jsonrpc-base
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-aiohttp
     pytestCheckHook
