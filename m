From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sympa: 6.2.76 -> 6.2.80
Date: Fri, 18 Dec 2026 09:18:53 +0000
Message-ID: <604120.patch.5fe84ac4909c@nixpkgs.nixlore.dev>
In-Reply-To: <604120@nixpkgs.nixlore.dev>
References: <604120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604120/commits/5fe84ac4909c8727cdf44509e67259ee81fadf9d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Keep perlEnv in sync with cpanfile
- Giving up Archive-Zip - sympa#1902

(cherry picked from commit 353911851e5f2eb10129942bbf446bfe7b8e9546)
(cherry picked from commit 1c9b82a565789b936a58e7608b9411d84f91972f)
---
 pkgs/by-name/sy/sympa/gettext-0.25.patch | 21 ---------------------
 pkgs/by-name/sy/sympa/package.nix        | 24 ++++++++++++++++++++----
 2 files changed, 20 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/sy/sympa/gettext-0.25.patch

diff --git a/pkgs/by-name/sy/sympa/gettext-0.25.patch b/pkgs/by-name/sy/sympa/gettext-0.25.patch
deleted file mode 100644
index cf1a71eec0b9..000000000000
--- a/pkgs/by-name/sy/sympa/gettext-0.25.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 2182b31..6292827 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -23,12 +23,14 @@
- # You should have received a copy of the GNU General Public License
- # along with this program.  If not, see <http://www.gnu.org/licenses/>.
- 
-+AC_CONFIG_MACRO_DIRS([m4])
-+
- AC_PREREQ(2.60)
- AC_INIT(sympa, 6.2.76, devel@sympa.community)
- AM_INIT_AUTOMAKE([foreign -Wall -Werror 1.9 tar-pax])
- m4_ifdef([AM_SILENT_RULES], [AM_SILENT_RULES([yes])])
--AM_PO_SUBDIRS
--GETTEXT_MACRO_VERSION=0.19
-+AM_GNU_GETTEXT([external])
-+AM_GNU_GETTEXT_VERSION([0.25])
- 
- AC_PREFIX_DEFAULT(/home/sympa)
- 
diff --git a/pkgs/by-name/sy/sympa/package.nix b/pkgs/by-name/sy/sympa/package.nix
index eee7f173fb12..c01f97ed9ead 100644
--- a/pkgs/by-name/sy/sympa/package.nix
+++ b/pkgs/by-name/sy/sympa/package.nix
@@ -12,7 +12,7 @@ let
   runtimeDir = "/run/sympa";
   perlEnv = perl.withPackages (
     p: with p; [
-      ArchiveZip
+      ArchiveZipSimpleZip
       CGI
       CGIFast
       ClassSingleton
@@ -25,6 +25,7 @@ let
       FileCopyRecursive
       FileNFSLock
       FilePath
+      GetoptLong
       HTMLParser
       HTMLFormatter
       HTMLTree
@@ -46,14 +47,21 @@ let
       TermProgressBar
       TemplateToolkit
       URI
+      URIFind
       UnicodeLineBreak
       UnicodeUTF8
       XMLLibXML
 
       ### Features
+      AuthCAS
       Clone
       CryptEksblowfish
+      CryptOpenSSLX509
+      CryptSMIME
+      CryptX
+      LWPProtocolHttps
 
+      DBDCSV
       DBDPg
       DBDSQLite
       DBDmysql
@@ -71,13 +79,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sympa";
-  version = "6.2.76";
+  version = "6.2.80";
 
   src = fetchFromGitHub {
     owner = "sympa-community";
     repo = "sympa";
     rev = finalAttrs.version;
-    sha256 = "sha256-XvLTO2Wau34zMoi+5d16JnWd/K96w2py9xC5oLlRfRM=";
+    sha256 = "sha256-VTIJzq6oELAFUXIVJjf8Z5G5fu3KWdukkhbKHGyC+lc=";
   };
 
   configureFlags = [
@@ -100,7 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   patches = [
     ./make-docs.patch
-    ./gettext-0.25.patch
   ];
 
   preInstall = ''
@@ -112,6 +119,15 @@ stdenv.mkDerivation (finalAttrs: {
     PATH="$TMP/bin:$PATH"
   '';
 
+  installFlags = [
+    "confdir=${placeholder "out"}/var/lib/sympa/etc"
+    "expldir=${placeholder "out"}/var/lib/sympa/list_data"
+    "lockdir=${placeholder "out"}/run/sympa"
+    "piddir=${placeholder "out"}/run/sympa"
+    "spooldir=${placeholder "out"}/var/lib/sympa/spool"
+    "sysconfdir=${placeholder "out"}/var/lib/sympa/etc"
+  ];
+
   postInstall = ''
     rm -rf "$TMP/bin"
   '';
