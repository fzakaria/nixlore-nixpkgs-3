From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] shuffledns: run version check
Date: Mon, 28 Dec 2026 03:21:30 +0000
Message-ID: <608326.patch.23e840782395@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/23e8407823952703e8268c8b5bd1e9d863a2c3f8
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ia26e20776386d077d77b6e712b0961ab6a6a6964
---
 pkgs/by-name/sh/shuffledns/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shuffledns/package.nix b/pkgs/by-name/sh/shuffledns/package.nix
index 3c6eca9d9541..2421d28af874 100644
--- a/pkgs/by-name/sh/shuffledns/package.nix
+++ b/pkgs/by-name/sh/shuffledns/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,15 +21,19 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/shuffledns" ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "-version";
+  versionCheckKeepEnvironment = [ "HOME" ];
 
   ldflags = [
     "-s"
     "-w"
   ];
 
-  versionCheckProgramArg = "-version";
-
   meta = {
     description = "massDNS wrapper to bruteforce and resolve the subdomains with wildcard handling support";
     longDescription = ''
