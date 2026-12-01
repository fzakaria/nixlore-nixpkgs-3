From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-repo: 2.68.1 -> 2.75
Date: Tue, 01 Dec 2026 16:57:09 +0000
Message-ID: <596177.patch.f7df0a5009cd@nixpkgs.nixlore.dev>
In-Reply-To: <596177@nixpkgs.nixlore.dev>
References: <596177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596177/commits/f7df0a5009cdfff372b8d13276acf3dab8705134
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://android.googlesource.com/tools/repo/+log/v2.68.1..v2.75

Upstream added "import time" to the import list of the launcher. This
change caused import-ssl-module.patch to fail. Refresh the patch context
so that it applies again.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/git-repo/import-ssl-module.patch | 7 ++-----
 pkgs/by-name/gi/git-repo/package.nix             | 4 ++--
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/git-repo/import-ssl-module.patch b/pkgs/by-name/gi/git-repo/import-ssl-module.patch
index 43e879a8ba17..924f22069b55 100644
--- a/pkgs/by-name/gi/git-repo/import-ssl-module.patch
+++ b/pkgs/by-name/gi/git-repo/import-ssl-module.patch
@@ -15,16 +15,13 @@ NameError: name 'ssl' is not defined
 builder for '/nix/store/4hvds8fv8xmzlm86yg9cf1lj6hrya7sg-amdvlk-src.drv' failed with exit code 1
 
 diff --git a/repo b/repo
-index 8b05def..f394b3e 100755
 --- a/repo
 +++ b/repo
-@@ -236,8 +236,9 @@ import optparse
+@@ -228,6 +228,7 @@ import optparse
  import re
  import shutil
  import stat
 +import ssl
+ import time
  import urllib.error
  import urllib.request
- 
- if sys.version_info[0] == 3:
-   import urllib.request
diff --git a/pkgs/by-name/gi/git-repo/package.nix b/pkgs/by-name/gi/git-repo/package.nix
index af1856191f7b..d57690a06436 100644
--- a/pkgs/by-name/gi/git-repo/package.nix
+++ b/pkgs/by-name/gi/git-repo/package.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-repo";
-  version = "2.68.1";
+  version = "2.75";
 
   src = fetchFromGitiles {
     url = "https://android.googlesource.com/tools/repo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RtwxFBshaY80aK3X0wkZjhrMLKSxbfq/1gY3R2B8mrA=";
+    hash = "sha256-LA+zsuUNcKwbY2OaYCdjZuSD59MM8cNR+r9HWjyB19Y=";
   };
 
   # Fix 'NameError: name 'ssl' is not defined'
