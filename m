From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gpodder: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:05:23 +0000
Message-ID: <605522.patch.25cb109e5622@nixpkgs.nixlore.dev>
In-Reply-To: <605522@nixpkgs.nixlore.dev>
References: <605522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605522/commits/25cb109e56225ceea321af0bd8a062824ddd8a41
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gp/gpodder/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gp/gpodder/package.nix b/pkgs/by-name/gp/gpodder/package.nix
index 9e492163ed0a..e2cfa85cfeb1 100644
--- a/pkgs/by-name/gp/gpodder/package.nix
+++ b/pkgs/by-name/gp/gpodder/package.nix
@@ -50,6 +50,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     adwaita-icon-theme
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with python3Packages; [
     minimock
     pytest
