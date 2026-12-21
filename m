From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.uploadserver: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:08:37 +0000
Message-ID: <605523.patch.5530364ba5b7@nixpkgs.nixlore.dev>
In-Reply-To: <605523@nixpkgs.nixlore.dev>
References: <605523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605523/commits/5530364ba5b7ed60bafe9888c23f8002d87b3caf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/uploadserver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/uploadserver/default.nix b/pkgs/development/python-modules/uploadserver/default.nix
index c74917220245..63648440b1db 100644
--- a/pkgs/development/python-modules/uploadserver/default.nix
+++ b/pkgs/development/python-modules/uploadserver/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytestCheckHook
     urllib3
