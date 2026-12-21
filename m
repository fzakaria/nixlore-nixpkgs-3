From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.aioautomower: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:08:33 +0000
Message-ID: <605523.patch.a6ddc3ecf9a1@nixpkgs.nixlore.dev>
In-Reply-To: <605523@nixpkgs.nixlore.dev>
References: <605523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605523/commits/a6ddc3ecf9a19df9de6d076e746e4b6733eaef20
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/aioautomower/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aioautomower/default.nix b/pkgs/development/python-modules/aioautomower/default.nix
index a873915510c8..b712eb35832d 100644
--- a/pkgs/development/python-modules/aioautomower/default.nix
+++ b/pkgs/development/python-modules/aioautomower/default.nix
@@ -47,6 +47,8 @@ buildPythonPackage (finalAttrs: {
     tzlocal
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     aiointercept
     aioresponses
