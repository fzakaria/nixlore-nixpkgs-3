From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cronie: 1.7.2 -> 1.8.0
Date: Tue, 22 Dec 2026 16:40:23 +0000
Message-ID: <606024.patch.a68df1f8deab@nixpkgs.nixlore.dev>
In-Reply-To: <606024@nixpkgs.nixlore.dev>
References: <606024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606024/commits/a68df1f8deaba0909bbca6d790bb00f12dccf598
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/cr/cronie/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cr/cronie/package.nix b/pkgs/by-name/cr/cronie/package.nix
index 2f69dcaa6a9f..a5f7fba6295c 100644
--- a/pkgs/by-name/cr/cronie/package.nix
+++ b/pkgs/by-name/cr/cronie/package.nix
@@ -2,29 +2,21 @@
   lib,
   autoreconfHook,
   fetchFromGitHub,
-  fetchpatch,
   stdenv,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cronie";
-  version = "1.7.2";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "cronie-crond";
     repo = "cronie";
-    rev = "cronie-${finalAttrs.version}";
-    hash = "sha256-WrzdpE9t7vWpc8QFoFs+S/HgHwsidRNmfcHp7ltSWQw=";
+    tag = "cronie-${finalAttrs.version}";
+    hash = "sha256-1sTtPFJ1lCHai6MXZe3x6Yga6A7GaBuMoTgnNSQcOxk=";
   };
 
-  patches = [
-    # Fix build with GCC 15
-    (fetchpatch {
-      url = "https://github.com/cronie-crond/cronie/commit/09c630c654b2aeff06a90a412cce0a60ab4955a4.patch";
-      hash = "sha256-OU6pCFeEPC32cPE3K9Uq9HuvpwdUZpaBtyxNOaJkFVM=";
-    })
-  ];
-
   configureFlags = [
     "--localstatedir=/var"
     "--sysconfdir=/etc"
@@ -39,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/cronie-crond/cronie";
     description = "Cron replacement, based on vixie-cron";
