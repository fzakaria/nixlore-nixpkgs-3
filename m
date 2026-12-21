From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cartography: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:05:22 +0000
Message-ID: <605522.patch.418f568c6556@nixpkgs.nixlore.dev>
In-Reply-To: <605522@nixpkgs.nixlore.dev>
References: <605522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605522/commits/418f568c6556cb93344f097fecdd9d839dd66896
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ca/cartography/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cartography/package.nix b/pkgs/by-name/ca/cartography/package.nix
index 926a3e90cf18..c1d1810efc50 100644
--- a/pkgs/by-name/ca/cartography/package.nix
+++ b/pkgs/by-name/ca/cartography/package.nix
@@ -98,6 +98,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   #   neo4j-rust = [ neo4j-rust-ext ];
   # };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with python3Packages; [
     moto
     pytest-asyncio
