From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Tue, 19 May 2020 08:48:11 +0000
Message-ID: <75435.c630680140@nixpkgs.nixlore.dev>
In-Reply-To: <75435@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#issuecomment-630680140
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed two commits from https://gitlab.freedesktop.org/libfprint/fprintd/-/merge_requests/40, now picking it completely:
```patch
diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
index 3f25e813279..f5bb97a65a5 100644
--- a/pkgs/tools/security/fprintd/default.nix
+++ b/pkgs/tools/security/fprintd/default.nix
@@ -42,6 +42,20 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/merge_requests/50.patch";
       sha256 = "1wqkk7bqig0fhjbq1487kxkh7yc9356qjsac1x27pzgakbayxpyy";
     })
+    # Fixes issue with ":" when there is multiple paths (might be the case on NixOS)
+    # https://gitlab.freedesktop.org/libfprint/fprintd/-/merge_requests/50
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/d7fec03f24d10f88d34581c72f0eef201f5eafac.patch";
+      sha256 = "QNN05WF4YZ0XiTwm5NkfqZDuQpyXlnrh+RJF9SNsCDk=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/merge_requests/40.patch";
+      sha256 = "43uPihK6HhygHw1Qplwci80Wseq/S77VUp+OdEECHmM=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/f401f399a85dbeb2de165b9b9162eb552ab6eea7.patch";
+      sha256 = "Pga+/QEkln8DOwGZfKM1r2urJX4Y3X0bozWWxKZ5ia0=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -75,10 +89,6 @@ stdenv.mkDerivation rec {
     pypamtest
   ];
 
-  PKG_CONFIG_DBUS_1_INTERFACES_DIR = "${placeholder "out"}/share/dbus-1/interfaces";
-  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
-  PKG_CONFIG_DBUS_1_DATADIR = "${placeholder "out"}/share";
-
   mesonFlags = [
     "-Dgtk_doc=true"
     "-Dpam_modules_dir=${placeholder "out"}/lib/security"
@@ -87,10 +97,18 @@ stdenv.mkDerivation rec {
     "-Dsystemd_system_unit_dir=${placeholder "out"}/lib/systemd/system"
   ];
 
-  # Ideally, we should find a way to execute the test here
-  # instead of the buildPhase.
+  PKG_CONFIG_DBUS_1_INTERFACES_DIR = "${placeholder "out"}/share/dbus-1/interfaces";
+  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
+  PKG_CONFIG_DBUS_1_DATADIR = "${placeholder "out"}/share";
+
+  # FIXME: Ugly hack for tests to find libpam_wrapper.so
+  LIBRARY_PATH = stdenv.lib.makeLibraryPath [ python3.pkgs.pypamtest ];
+
   doCheck = true;
-  checkPhase = ":";
+
+  postPatch = ''
+    patchShebangs po/check-translations.sh
+  '';
 
   meta = with stdenv.lib; {
     homepage = "https://fprint.freedesktop.org/";

```
But it still fails and the errors are even less helpful:
```
21/26 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_auth                                 FAIL           0.97s (exit status 1)

--- command ---
08:42:36 LD_PRELOAD='/nix/store/7a2q4pykjq9c0jjmdf2v96wjpsvzy8i1-libpam-wrapper-1.1.3/lib/libpam_wrapper.so' TOPSRCDIR='/build/source' TOPBUILDDIR='/build/source/build' G_SLICE='always-malloc' MALLOC_CHECK_='2' G_DEBUG='fatal-warnings' PAM_WRAPPER_SERVICE_DIR='/build/source/build/tests/pam/services' PAM_WRAPPER_DEBUGLEVEL='2' PAM_WRAPPER='1' MALLOC_PERTURB_='55' /nix/store/2dcsn57cgaxs92ha5swihrab0g3l2h6g-python3-3.7.7/bin/python3 /build/source/tests/pam/test_pam_fprintd.py TestPamFprintd.test_pam_fprintd_auth
--- stdout ---
Using template from /build/source/tests/dbusmock/fprintd.py
test_pam_fprintd_auth (__main__.TestPamFprintd) ... ERROR

======================================================================
ERROR: test_pam_fprintd_auth (__main__.TestPamFprintd)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/pam/test_pam_fprintd.py", line 99, in test_pam_fprintd_auth
    res = pypamtest.run_pamtest("toto", "fprintd-pam-test", [tc], [ 'unused' ])
pypamtest.PamTestError: [Errno 1] pam_start failed()

----------------------------------------------------------------------
Ran 1 test in 0.649s

FAILED (errors=1)
--- stderr ---
PWRAP_DEBUG[<unknown> (965)] - pwrap_init: Initialize pam_wrapper
PWRAP_DEBUG[<unknown> (965)] - pwrap_init: Copy /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so.2.0.0 to /tmp/pam.g/lib/libpam.so.0
PWRAP_DEBUG[<unknown> (965)] - copy_confdir: Copy config files from /build/source/build/tests/pam/services to /tmp/pam.g
PWRAP_DEBUG[<unknown> (965)] - pwrap_init: Successfully initialized pam_wrapper
PWRAP_DEBUG[<unknown> (967)] - pwrap_init: Initialize pam_wrapper
PWRAP_DEBUG[<unknown> (967)] - pwrap_init: Copy /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so.2.0.0 to /tmp/pam.i/lib/libpam.so.0
PWRAP_DEBUG[<unknown> (967)] - copy_confdir: Copy config files from /build/source/build/tests/pam/services to /tmp/pam.i
PWRAP_DEBUG[<unknown> (967)] - pwrap_init: Successfully initialized pam_wrapper
PWRAP_DEBUG[<unknown> (970)] - pwrap_init: Initialize pam_wrapper
PWRAP_DEBUG[<unknown> (970)] - pwrap_init: Copy /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so.2.0.0 to /tmp/pam.l/lib/libpam.so.0
PWRAP_DEBUG[<unknown> (970)] - copy_confdir: Copy config files from /build/source/build/tests/pam/services to /tmp/pam.l
PWRAP_DEBUG[<unknown> (970)] - pwrap_init: Successfully initialized pam_wrapper
PWRAP_DEBUG[<unknown> (965)] - pwrap_load_lib_handle: Opened /tmp/pam.g/lib/libpam.so.0

-------
```
