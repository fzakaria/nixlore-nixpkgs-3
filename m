From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Fix GZip build on Illumos
Date: Wed, 27 Feb 2013 17:00:33 +0000
Message-ID: <342.patch.efd3c3134a05@nixpkgs.nixlore.dev>
In-Reply-To: <342@nixpkgs.nixlore.dev>
References: <342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342/commits/efd3c3134a05602468fcd21eaffb8e70aa2ce638
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/gzip/default.nix       |  2 +-
 .../gzip/skip-perl-requiring-tests.patch      | 11 ----------
 .../compression/gzip/skip-some-tests.patch    | 21 +++++++++++++++++++
 3 files changed, 22 insertions(+), 12 deletions(-)
 delete mode 100644 pkgs/tools/compression/gzip/skip-perl-requiring-tests.patch
 create mode 100644 pkgs/tools/compression/gzip/skip-some-tests.patch

diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index 89c4400a79f8..d10b998dcf2d 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (rec {
 
   doCheck = true;
 
-  patches = [ ./skip-perl-requiring-tests.patch ];
+  patches = [ ./skip-some-tests.patch ];
 
   meta = {
     homepage = http://www.gnu.org/software/gzip/;
diff --git a/pkgs/tools/compression/gzip/skip-perl-requiring-tests.patch b/pkgs/tools/compression/gzip/skip-perl-requiring-tests.patch
deleted file mode 100644
index 70d83f3a3ac2..000000000000
--- a/pkgs/tools/compression/gzip/skip-perl-requiring-tests.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-zgrep-signal skipping fails with weird Bad file number error on illumos
---- gzip-1.5/tests/Makefile.in.orig	2012-06-17 17:07:08.000000000 +0000
-+++ gzip-1.5/tests/Makefile.in	2013-02-15 22:33:59.727976217 +0000
-@@ -1421,7 +1421,6 @@
-   trailing-nul				\
-   zdiff					\
-   zgrep-f				\
--  zgrep-signal				\
-   znew-k
- 
- EXTRA_DIST = \
diff --git a/pkgs/tools/compression/gzip/skip-some-tests.patch b/pkgs/tools/compression/gzip/skip-some-tests.patch
new file mode 100644
index 000000000000..ebcda684ef70
--- /dev/null
+++ b/pkgs/tools/compression/gzip/skip-some-tests.patch
@@ -0,0 +1,21 @@
+Skip tests requiring Perl and less (more).
+Also zgrep-signal skipping fails with weird Bad file number error on illumos.
+--- gzip-1.5/tests/Makefile.in.orig	2013-02-23 15:15:08.017048868 +0000
++++ gzip-1.5/tests/Makefile.in	2013-02-23 15:15:32.756197039 +0000
+@@ -1421,7 +1421,6 @@
+   trailing-nul				\
+   zdiff					\
+   zgrep-f				\
+-  zgrep-signal				\
+   znew-k
+ 
+ EXTRA_DIST = \
+@@ -1441,8 +1440,6 @@
+   zfgrep	\
+   zforce	\
+   zgrep		\
+-  zless		\
+-  zmore		\
+   znew
+ 
+ TESTS_ENVIRONMENT = \
