From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ha-mcp: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:11:48 +0000
Message-ID: <605524.patch.d128e50296c8@nixpkgs.nixlore.dev>
In-Reply-To: <605524@nixpkgs.nixlore.dev>
References: <605524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605524/commits/d128e50296c807f0b98d9eb63c5d7e3f484f060c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/ha-mcp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index 75c1ff1c5d32..83e35abcda14 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -123,6 +123,8 @@ buildPythonPackage (finalAttrs: {
   ++ py-key-value-aio.optional-dependencies.memory
   ++ httpx.optional-dependencies.socks;
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     bash
     gitMinimal
