From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg_25_experimental: 2.5.24 -> 2.5.25
Date: Tue, 22 Dec 2026 11:08:01 +0000
Message-ID: <605952.patch.b1e5db982ea6@nixpkgs.nixlore.dev>
In-Reply-To: <605952@nixpkgs.nixlore.dev>
References: <605952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605952/commits/b1e5db982ea650a71b034569450aa45e8b6e65f9
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gnupg.git;a=blob;f=NEWS;hb=refs/tags/gnupg-2.5.25

Update the FreePG patch set to the current main branch and refresh
static.patch against the 2.5.25 configure script, which upstream
regenerated with a different autoconf version.
---
 .../gn/gnupg_25_experimental/package.nix      |  10 +-
 .../gn/gnupg_25_experimental/static.patch     | 103 ++++++++----------
 2 files changed, 52 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/gn/gnupg_25_experimental/package.nix b/pkgs/by-name/gn/gnupg_25_experimental/package.nix
index 5a6749ad76c2..24862a0da546 100644
--- a/pkgs/by-name/gn/gnupg_25_experimental/package.nix
+++ b/pkgs/by-name/gn/gnupg_25_experimental/package.nix
@@ -40,11 +40,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnupg";
-  version = "2.5.24";
+  version = "2.5.25";
 
   src = fetchurl {
     url = "mirror://gnupg/gnupg/gnupg-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-vxSdAaK5/MDkWJuK6Gl9PVxVfqSO2Vo/pV3TsRh+YDk=";
+    hash = "sha256-y5L53UgV0iBmgqDrk+neyITPm86tN0rmp8qR358lAJE=";
   };
 
   strictDeps = true;
@@ -94,9 +94,9 @@ stdenv.mkDerivation (finalAttrs: {
   freepgPatches = fetchFromGitLab {
     owner = "freepg";
     repo = "gnupg";
-    # using rev until source-2.5.24-freepg exists
-    rev = "6099406aeebbb1447a3232bf57a742debcbab3cb";
-    hash = "sha256-a1ABzDOtWImPZrtl4/XDDmshMT4dj4n9U46jlwTlJ5Q=";
+    # using rev until source-2.5.25-freepg exists
+    rev = "046fc47d52d24cbda433fa24034b6f0669d5ef10";
+    hash = "sha256-7ophnOTD6MYmqtyTvqQmcO4EeTtIKRCb5WjoSFLaF8k=";
   };
 
   patches = [
diff --git a/pkgs/by-name/gn/gnupg_25_experimental/static.patch b/pkgs/by-name/gn/gnupg_25_experimental/static.patch
index 7aa3cd4e874e..5bd11cd82ddf 100644
--- a/pkgs/by-name/gn/gnupg_25_experimental/static.patch
+++ b/pkgs/by-name/gn/gnupg_25_experimental/static.patch
@@ -8,15 +8,15 @@ won't be linked when tss2-esys is a static library.
 ---
 Link: https://dev.gnupg.org/D606
 
- configure    | 132 ++++++++++++++++++++++++++++-----------------------
- configure.ac |   5 +-
- 2 files changed, 75 insertions(+), 62 deletions(-)
+ configure    | 119 ++++++++++++++++++++++++++++-----------------------
+ configure.ac |   5 +--
+ 2 files changed, 68 insertions(+), 56 deletions(-)
 
 diff --git a/configure b/configure
-index f5d8bef90..e7f4fb175 100755
+index 1e9e47b..22aa695 100755
 --- a/configure
 +++ b/configure
-@@ -696,12 +696,12 @@ TEST_LIBTSS_FALSE
+@@ -669,12 +669,12 @@ TEST_LIBTSS_FALSE
  TEST_LIBTSS_TRUE
  HAVE_LIBTSS_FALSE
  HAVE_LIBTSS_TRUE
@@ -31,7 +31,7 @@ index f5d8bef90..e7f4fb175 100755
  W32SOCKLIBS
  NETLIBS
  CROSS_COMPILING_FALSE
-@@ -1030,7 +1030,9 @@ PKG_CONFIG_LIBDIR
+@@ -997,7 +997,9 @@ PKG_CONFIG_LIBDIR
  SQLITE3_CFLAGS
  SQLITE3_LIBS
  LIBGNUTLS_CFLAGS
@@ -42,7 +42,7 @@ index f5d8bef90..e7f4fb175 100755
  
  
  # Initialize some variables set by options.
-@@ -1805,6 +1807,9 @@ Some influential environment variables:
+@@ -1772,6 +1774,9 @@ Some influential environment variables:
                C compiler flags for LIBGNUTLS, overriding pkg-config
    LIBGNUTLS_LIBS
                linker flags for LIBGNUTLS, overriding pkg-config
@@ -52,7 +52,7 @@ index f5d8bef90..e7f4fb175 100755
  
  Use these variables to override the choices made by `configure' or to help
  it to find libraries and programs with nonstandard names/locations.
-@@ -15579,62 +15579,71 @@ else
+@@ -15576,62 +15581,71 @@ else
  fi
  
    elif test "$with_tss" = intel; then
@@ -60,7 +60,21 @@ index f5d8bef90..e7f4fb175 100755
 -$as_echo_n "checking for library containing Esys_Initialize... " >&6; }
 -if ${ac_cv_search_Esys_Initialize+:} false; then :
 -  $as_echo_n "(cached) " >&6
--else
++  pkg_failed=no
++{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking for LIBTSS" >&5
++printf %s "checking for LIBTSS... " >&6; }
++if test -n "$LIBTSS_CFLAGS"; then
++    pkg_cv_LIBTSS_CFLAGS="$LIBTSS_CFLAGS"
++ elif test -n "$PKG_CONFIG"; then
++    if test -n "$PKG_CONFIG" && \
++    { { printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$PKG_CONFIG --exists --print-errors \"tss2-esys tss2-mu tss2-rc tss2-tctildr\""; } >&5
++  ($PKG_CONFIG --exists --print-errors "tss2-esys tss2-mu tss2-rc tss2-tctildr") 2>&5
++  ac_status=$?
++  printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
++  test $ac_status = 0; }; then
++  pkg_cv_LIBTSS_CFLAGS=`$PKG_CONFIG --cflags "tss2-esys tss2-mu tss2-rc tss2-tctildr" 2>/dev/null`
++		      test "x$?" != "x0" && pkg_failed=yes
+ else
 -  ac_func_search_save_LIBS=$LIBS
 -cat confdefs.h - <<_ACEOF >conftest.$ac_ext
 -/* end confdefs.h.  */
@@ -89,49 +103,18 @@ index f5d8bef90..e7f4fb175 100755
 -  fi
 -  if ac_fn_c_try_link "$LINENO"; then :
 -  ac_cv_search_Esys_Initialize=$ac_res
--fi
++  pkg_failed=yes
+ fi
 -rm -f core conftest.err conftest.$ac_objext \
 -    conftest$ac_exeext
 -  if ${ac_cv_search_Esys_Initialize+:} false; then :
 -  break
--fi
++ else
++    pkg_failed=untried
+ fi
 -done
 -if ${ac_cv_search_Esys_Initialize+:} false; then :
 -
--else
--  ac_cv_search_Esys_Initialize=no
--fi
--rm conftest.$ac_ext
--LIBS=$ac_func_search_save_LIBS
--fi
--{ $as_echo "$as_me:${as_lineno-$LINENO}: result: $ac_cv_search_Esys_Initialize" >&5
--$as_echo "$ac_cv_search_Esys_Initialize" >&6; }
--ac_res=$ac_cv_search_Esys_Initialize
--if test "$ac_res" != no; then :
--  test "$ac_res" = "none required" || LIBS="$ac_res $LIBS"
--  have_libtss=Intel
--else
--  as_fn_error $? "Intel TPM Software Stack requested but not found" "$LINENO" 5
-+  pkg_failed=no
-+{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking for LIBTSS" >&5
-+printf %s "checking for LIBTSS... " >&6; }
-+if test -n "$LIBTSS_CFLAGS"; then
-+    pkg_cv_LIBTSS_CFLAGS="$LIBTSS_CFLAGS"
-+ elif test -n "$PKG_CONFIG"; then
-+    if test -n "$PKG_CONFIG" && \
-+    { { printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$PKG_CONFIG --exists --print-errors \"tss2-esys tss2-mu tss2-rc tss2-tctildr\""; } >&5
-+  ($PKG_CONFIG --exists --print-errors "tss2-esys tss2-mu tss2-rc tss2-tctildr") 2>&5
-+  ac_status=$?
-+  printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
-+  test $ac_status = 0; }; then
-+  pkg_cv_LIBTSS_CFLAGS=`$PKG_CONFIG --cflags "tss2-esys tss2-mu tss2-rc tss2-tctildr" 2>/dev/null`
-+		      test "x$?" != "x0" && pkg_failed=yes
-+else
-+  pkg_failed=yes
-+fi
-+ else
-+    pkg_failed=untried
-+fi
 +if test -n "$LIBTSS_LIBS"; then
 +    pkg_cv_LIBTSS_LIBS="$LIBTSS_LIBS"
 + elif test -n "$PKG_CONFIG"; then
@@ -143,12 +126,21 @@ index f5d8bef90..e7f4fb175 100755
 +  test $ac_status = 0; }; then
 +  pkg_cv_LIBTSS_LIBS=`$PKG_CONFIG --libs "tss2-esys tss2-mu tss2-rc tss2-tctildr" 2>/dev/null`
 +		      test "x$?" != "x0" && pkg_failed=yes
-+else
+ else
+-  ac_cv_search_Esys_Initialize=no
 +  pkg_failed=yes
-+fi
+ fi
+-rm conftest.$ac_ext
+-LIBS=$ac_func_search_save_LIBS
 + else
 +    pkg_failed=untried
-+fi
+ fi
+-{ $as_echo "$as_me:${as_lineno-$LINENO}: result: $ac_cv_search_Esys_Initialize" >&5
+-$as_echo "$ac_cv_search_Esys_Initialize" >&6; }
+-ac_res=$ac_cv_search_Esys_Initialize
+-if test "$ac_res" != no; then :
+-  test "$ac_res" = "none required" || LIBS="$ac_res $LIBS"
+-  have_libtss=Intel
 +if test $pkg_failed = yes; then
 +        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: no" >&5
 +printf "%s\n" "no" >&6; }
@@ -171,7 +163,8 @@ index f5d8bef90..e7f4fb175 100755
 +        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: no" >&5
 +printf "%s\n" "no" >&6; }
 +	as_fn_error $? "Intel TPM Software Stack requested but not found" "$LINENO" 5
-+else
+ else
+-  as_fn_error $? "Intel TPM Software Stack requested but not found" "$LINENO" 5
 +	LIBTSS_CFLAGS=$pkg_cv_LIBTSS_CFLAGS
 +	LIBTSS_LIBS=$pkg_cv_LIBTSS_LIBS
 +        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: yes" >&5
@@ -180,19 +173,19 @@ index f5d8bef90..e7f4fb175 100755
  fi
  
    else
-@@ -16768,7 +16783,6 @@ printf "%s\n" "$as_me: WARNING: Need Esys_TR_GetTpmHandle API (usually requires
+@@ -15727,7 +15741,6 @@ $as_echo "$as_me: WARNING: Need Esys_TR_GetTpmHandle API (usually requires Intel
  
  fi
  
 -    LIBTSS_LIBS="$LIBS -ltss2-mu -ltss2-rc -ltss2-tctildr"
  
- printf "%s\n" "#define HAVE_INTEL_TSS 1" >>confdefs.h
+ $as_echo "#define HAVE_INTEL_TSS 1" >>confdefs.h
  
 diff --git a/configure.ac b/configure.ac
-index 94bc80583..e88d0f650 100644
+index d0caf4d..14bf61a 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -1574,8 +1574,8 @@ if test "$build_tpm2d" = "yes"; then
+@@ -1561,8 +1561,8 @@ if test "$build_tpm2d" = "yes"; then
      AC_SEARCH_LIBS([TSS_Create],[tss ibmtss],have_libtss=IBM,
                     [AC_MSG_ERROR([IBM TPM Software Stack requested but not found])])
    elif test "$with_tss" = intel; then
@@ -203,7 +196,7 @@ index 94bc80583..e88d0f650 100644
    else
      AC_MSG_ERROR([Invalid TPM Software Stack requested: $with_tss])
    fi
-@@ -1605,7 +1605,6 @@ if test "$build_tpm2d" = "yes"; then
+@@ -1592,7 +1592,6 @@ if test "$build_tpm2d" = "yes"; then
  	AC_MSG_WARN([Need Esys_TR_GetTpmHandle API (usually requires Intel TSS 2.4.0 or later, disabling TPM support)])
  	have_libtss=no
      ])
@@ -211,5 +204,3 @@ index 94bc80583..e88d0f650 100644
      AC_DEFINE(HAVE_INTEL_TSS, 1, [Defined if we have the Intel TSS])
    fi
    LIBS="$_save_libs"
--- 
-2.51.0
