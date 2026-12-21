From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.workos: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:08:38 +0000
Message-ID: <605523.patch.00997e332a1b@nixpkgs.nixlore.dev>
In-Reply-To: <605523@nixpkgs.nixlore.dev>
References: <605523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605523/commits/00997e332a1b99080434f09c29f2bfac66be8cbb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/workos/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/workos/default.nix b/pkgs/development/python-modules/workos/default.nix
index 88ccb52bb463..cb323810e1e3 100644
--- a/pkgs/development/python-modules/workos/default.nix
+++ b/pkgs/development/python-modules/workos/default.nix
@@ -33,6 +33,8 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
