From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] icloudpd: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:05:24 +0000
Message-ID: <605522.patch.27d8fd49c703@nixpkgs.nixlore.dev>
In-Reply-To: <605522@nixpkgs.nixlore.dev>
References: <605522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605522/commits/27d8fd49c703a1b89275ebd92ff5d7f5d0f506a1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ic/icloudpd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index b1cf539bbe89..0589d29ef6aa 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -42,6 +42,8 @@ python314Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python314Packages; [ setuptools ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with python314Packages; [
     freezegun
     mock
