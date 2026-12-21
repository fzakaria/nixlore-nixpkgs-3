From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.checkdmarc: allow local networking on darwin
Date: Mon, 21 Dec 2026 13:08:34 +0000
Message-ID: <605523.patch.f52369cf2f0d@nixpkgs.nixlore.dev>
In-Reply-To: <605523@nixpkgs.nixlore.dev>
References: <605523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605523/commits/f52369cf2f0d4fc3576f9da06714ffb7a1a6f10c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/checkdmarc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/checkdmarc/default.nix b/pkgs/development/python-modules/checkdmarc/default.nix
index 524f926c6efa..d7c6777da367 100644
--- a/pkgs/development/python-modules/checkdmarc/default.nix
+++ b/pkgs/development/python-modules/checkdmarc/default.nix
@@ -57,6 +57,8 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ dnspython.optional-dependencies.doh;
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     httpx
     pytestCheckHook
