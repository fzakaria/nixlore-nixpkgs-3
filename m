From: "Ashley Nelson" <amn@fantashley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/81] barman: 3.20.1 -> 3.21.0
Date: Sat, 26 Dec 2026 17:02:35 +0000
Message-ID: <607698.patch.12818b8e580c@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/12818b8e580c9427504974832df6e09cd7660da1
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/EnterpriseDB/barman/blob/release/3.21.0/RELNOTES.md
Assisted-by: Claude Code (Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/by-name/ba/barman/02-py-stdlib-stat.patch | 14 +++-----------
 pkgs/by-name/ba/barman/package.nix             |  6 ++----
 2 files changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ba/barman/02-py-stdlib-stat.patch b/pkgs/by-name/ba/barman/02-py-stdlib-stat.patch
index 6a7133ef88a8..e9b83577d954 100644
--- a/pkgs/by-name/ba/barman/02-py-stdlib-stat.patch
+++ b/pkgs/by-name/ba/barman/02-py-stdlib-stat.patch
@@ -1,16 +1,8 @@
 diff --git a/src/barman/fs.py b/src/barman/fs.py
-index 3870a342..955d6eae 100644
+index 859164f..960de5e 100644
 --- a/src/barman/fs.py
 +++ b/src/barman/fs.py
-@@ -17,6 +17,7 @@
- # along with Barman.  If not, see <http://www.gnu.org/licenses/>.
- 
- import logging
-+import os
- import re
- import shutil
- import sys
-@@ -163,26 +164,7 @@ class UnixLocalCommand(object):
+@@ -164,26 +164,7 @@ class UnixLocalCommand(object):
          """
          if not self.exists(path):
              raise FsOperationFailed("Following path does not exist: %s" % path)
@@ -38,7 +30,7 @@ index 3870a342..955d6eae 100644
  
      def validate_file_mode(self, path, mode):
          """
-@@ -434,15 +416,7 @@ class UnixLocalCommand(object):
+@@ -443,15 +424,7 @@ class UnixLocalCommand(object):
          """
          if not self.exists(path):
              raise FsOperationFailed("Following path does not exist: %s" % path)
diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index d66f4b413cab..9a59fa59f2b9 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -9,14 +9,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "barman";
-  version = "3.20.1";
+  version = "3.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EnterpriseDB";
     repo = "barman";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-wNagSqTuDHGnqUW/DWQ42juse5F+WPsvevB0OLhH06U=";
+    hash = "sha256-Qr1z+yqgXeDUs0f5ThROnhwYx/ngOVryGHIym0CWNNc=";
   };
 
   patches = [
@@ -29,8 +29,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   postPatch = ''
     substituteInPlace src/barman/encryption.py \
       --replace-fail '"file"' '"${lib.getExe file}"'
-    substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.11.17,<0.13' 'uv_build>=0.11.17'
   '';
 
   build-system = with python3Packages; [
