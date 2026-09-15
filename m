From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] powerview: drop mcp_1 override
Date: Tue, 15 Sep 2026 07:15:04 +0000
Message-ID: <563493.patch.3564326bf4d4@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/3564326bf4d4cfbe6c0b02245b78d9dede6b6b80
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071504.-47Zqzyxwo--9hF1OZEXs8Vcphn4cPhV9mYuwNQmap8@z>

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/po/powerview/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/po/powerview/package.nix b/pkgs/by-name/po/powerview/package.nix
index 4410ea06372d..5e79db6ad271 100644
--- a/pkgs/by-name/po/powerview/package.nix
+++ b/pkgs/by-name/po/powerview/package.nix
@@ -4,15 +4,7 @@
   fetchFromGitHub,
 }:
 
-let
-  pythonPackages = python3Packages.overrideScope (
-    final: prev: {
-      # Necessary until fastmcp works with mcp 2.x
-      mcp = final.mcp_1;
-    }
-  );
-in
-pythonPackages.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "powerview";
   version = "2026.2.1";
   pyproject = true;
@@ -32,9 +24,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [ "chardet" ];
 
-  build-system = with pythonPackages; [ setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with pythonPackages; [
+  dependencies = with python3Packages; [
     chardet
     dnspython
     dsinternals
@@ -51,7 +43,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     validators
   ];
 
-  optional-dependencies = with pythonPackages; {
+  optional-dependencies = with python3Packages; {
     mcp = [
       mcp
     ];
