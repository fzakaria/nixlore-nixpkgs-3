From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git: fix git-sh-i18n patch to apply, re-enable?
Date: Thu, 20 Dec 2018 16:59:44 +0000
Message-ID: <52575.patch.f77801d3834c@nixpkgs.nixlore.dev>
In-Reply-To: <52575@nixpkgs.nixlore.dev>
References: <52575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52575/commits/f77801d3834c57950df20deeee0733cf45e67f14
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git/default.nix            | 2 +-
 .../version-management/git-and-tools/git/git-sh-i18n.patch      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 0e77cc58b9d3..8953dc2b2720 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
 
   patches = [
     ./docbook2texi.patch
-    #./git-sh-i18n.patch
+    ./git-sh-i18n.patch
     ./ssh-path.patch
     ./git-send-email-honor-PATH.patch
     ./installCheck-path.patch
diff --git a/pkgs/applications/version-management/git-and-tools/git/git-sh-i18n.patch b/pkgs/applications/version-management/git-and-tools/git/git-sh-i18n.patch
index 216c0e56b44c..eba5f533f600 100644
--- a/pkgs/applications/version-management/git-and-tools/git/git-sh-i18n.patch
+++ b/pkgs/applications/version-management/git-and-tools/git/git-sh-i18n.patch
@@ -6,7 +6,7 @@
 
 -# First decide what scheme to use...
 -GIT_INTERNAL_GETTEXT_SH_SCHEME=fallthrough
--if test -n "$GIT_GETTEXT_POISON"
+-if test -n "$GIT_TEST_GETTEXT_POISON"
 -then
 -	GIT_INTERNAL_GETTEXT_SH_SCHEME=poison
 -elif test -n "@@USE_GETTEXT_SCHEME@@"
