From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.renault-api: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:08:36 +0000
Message-ID: <605523.patch.aec11452ead0@nixpkgs.nixlore.dev>
In-Reply-To: <605523@nixpkgs.nixlore.dev>
References: <605523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605523/commits/aec11452ead0a2165d3a43311a1bd7dd4479117b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/renault-api/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/renault-api/default.nix b/pkgs/development/python-modules/renault-api/default.nix
index 4676d8e5d87e..e1ec0511f678 100644
--- a/pkgs/development/python-modules/renault-api/default.nix
+++ b/pkgs/development/python-modules/renault-api/default.nix
@@ -54,6 +54,8 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     aiointercept
     pytest-asyncio
