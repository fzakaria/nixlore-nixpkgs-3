From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] brutalmaze: unpin Python 3.12, fix build
Date: Tue, 29 Dec 2026 10:23:47 +0000
Message-ID: <608869.patch.f2aa76a7913a@nixpkgs.nixlore.dev>
In-Reply-To: <608869@nixpkgs.nixlore.dev>
References: <608869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608869/commits/f2aa76a7913a0402ca7a241420d1c2a4c8195fd7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229102347.IQu6aQ999xTNVlKA3ONSsDddUiMpFYvMoB6vdClyn4U@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/br/brutalmaze/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/br/brutalmaze/package.nix b/pkgs/by-name/br/brutalmaze/package.nix
index f956a4444624..19baac3b3f56 100644
--- a/pkgs/by-name/br/brutalmaze/package.nix
+++ b/pkgs/by-name/br/brutalmaze/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
   fetchFromSourcehut,
-  python312Packages,
+  python3Packages,
 }:
 
-python312Packages.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "brutalmaze";
   version = "1.1.1";
   pyproject = true;
@@ -21,11 +21,11 @@ python312Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "pygame" "pygame-ce"
   '';
 
-  nativeBuildInputs = with python312Packages; [
-    flit-core
+  nativeBuildInputs = with python3Packages; [
+    flit-core_3
   ];
 
-  propagatedBuildInputs = with python312Packages; [
+  propagatedBuildInputs = with python3Packages; [
     loca
     palace
     pygame-ce
