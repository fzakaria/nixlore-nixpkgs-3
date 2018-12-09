From: "rht" <rhtbot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: 2.19.2 -> 2.20.0
Date: Sun, 09 Dec 2018 23:08:33 +0000
Message-ID: <51804.patch.0abbde460a1e@nixpkgs.nixlore.dev>
In-Reply-To: <51804@nixpkgs.nixlore.dev>
References: <51804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51804/commits/0abbde460a1e6ec34f14f08fcfbfd821a082a550
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/git/git/blob/master/Documentation/RelNotes/2.20.0.txt
---
 .../version-management/git-and-tools/git/default.nix |  5 ++---
 .../git-and-tools/git/git-sh-i18n.patch              |  4 ++--
 .../git-and-tools/git/installCheck-path.patch        | 12 ------------
 3 files changed, 4 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-and-tools/git/installCheck-path.patch

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 88704ef281eb..f9366a6b10bd 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -20,7 +20,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.19.2";
+  version = "2.20.0";
   svn = subversionClient.override { perlBindings = perlSupport; };
 in
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    sha256 = "1scbggzghkzzfqg4ky3qh7h9w87c3zya4ls5disz7dbx56is7sgw";
+    sha256 = "07yq186wb3wqvvmzhhsca57m979p7jprkk4h2a516jz1fd87755w";
   };
 
   outputs = [ "out" ] ++ stdenv.lib.optional perlSupport "gitweb";
@@ -45,7 +45,6 @@ stdenv.mkDerivation {
     ./git-sh-i18n.patch
     ./ssh-path.patch
     ./git-send-email-honor-PATH.patch
-    ./installCheck-path.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/applications/version-management/git-and-tools/git/git-sh-i18n.patch b/pkgs/applications/version-management/git-and-tools/git/git-sh-i18n.patch
index 216c0e56b44c..afb78e8b7b33 100644
--- a/pkgs/applications/version-management/git-and-tools/git/git-sh-i18n.patch
+++ b/pkgs/applications/version-management/git-and-tools/git/git-sh-i18n.patch
@@ -1,12 +1,12 @@
 --- a/git-sh-i18n.sh
 +++ b/git-sh-i18n.sh
-@@ -15,87 +15,11 @@
+@@ -15,87 +15,11 @@ else
  fi
  export TEXTDOMAINDIR
 
 -# First decide what scheme to use...
 -GIT_INTERNAL_GETTEXT_SH_SCHEME=fallthrough
--if test -n "$GIT_GETTEXT_POISON"
+-if test -n "$GIT_TEST_GETTEXT_POISON"
 -then
 -	GIT_INTERNAL_GETTEXT_SH_SCHEME=poison
 -elif test -n "@@USE_GETTEXT_SCHEME@@"
diff --git a/pkgs/applications/version-management/git-and-tools/git/installCheck-path.patch b/pkgs/applications/version-management/git-and-tools/git/installCheck-path.patch
deleted file mode 100644
index 8c68fb9f186b..000000000000
--- a/pkgs/applications/version-management/git-and-tools/git/installCheck-path.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/t/test-lib.sh b/t/test-lib.sh
---- a/t/test-lib.sh
-+++ b/t/test-lib.sh
-@@ -923,7 +923,7 @@
- then
- 	GIT_EXEC_PATH=$($GIT_TEST_INSTALLED/git --exec-path)  ||
- 	error "Cannot run git from $GIT_TEST_INSTALLED."
--	PATH=$GIT_TEST_INSTALLED:$GIT_BUILD_DIR:$PATH
-+	PATH=$GIT_TEST_INSTALLED:$GIT_BUILD_DIR/t/helper:$GIT_BUILD_DIR:$PATH
- 	GIT_EXEC_PATH=${GIT_TEST_EXEC_PATH:-$GIT_EXEC_PATH}
- else # normal case, use ../bin-wrappers only unless $with_dashes:
- 	git_bin_dir="$GIT_BUILD_DIR/bin-wrappers"
