From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] scantpaper: 3.0.11 -> 4.0.3
Date: Sun, 27 Dec 2026 08:58:32 +0000
Message-ID: <607963.patch.d17c94a0c7fb@nixpkgs.nixlore.dev>
In-Reply-To: <607963@nixpkgs.nixlore.dev>
References: <607963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607963/commits/d17c94a0c7fb3a9062c48cb8f3134b3f0ca152c8
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I started working on this a few days ago, but only just had time to
polish this up. In the mean time,
https://github.com/NixOS/nixpkgs/pull/587986 appeared, which also
upgrades scantpaper, but disables the tests. I went to the effort of
making the tests pass, so I thought I'd share the work. There also some other cleanup (dropped dependencies) that I think are worth having.)

scantpaper is moving very fast (seems to be very agentic), and a lot has
changed. The big change is gtk3 to gtk4, but there are other various new
test dependencies, and some dropped dependencies. I got the full list by
reading these diffs in scantpaper:

```console
git diff v3.0.11:README.md v4.0.3:README.md
git diff v3.0.11:pyproject.toml v4.0.3:pyproject.toml
```

Some explanation of the more opaque changes I made:

- There are some new gui-based tests (such as `test_configure_fractional_spinbutton_focus_leave_commits`)
that failed because they cannot discover the relevant gsettings schemas. To get these tests passing, I
expanded `XDG_DATA_DIRS` with those paths in a `preInstallCheck`. There's precedent for this approach elsewhere
in nixpkgs, see [hyprmod](https://github.com/NixOS/nixpkgs/blob/58a4d239dccd46a77c2f17f668cde8abd883a87b/pkgs/by-name/hy/hyprmod/package.nix#L75-L77),
however, I think it would be nicer if we could instead use the logic already in `wrapGAppsHook`. I couldn't see a nice way of doing that, though.
- I noticed that `pytest-cov-stub` works now, so i switched to using it.
  I did have to ignore the newly added `dev/tests/test_check_test_coverage.py`
  as it fails because we don't provide the `coverage` package. rather than add coverage,
  I opted to skip the test, per the reasoning from <doc/languages-frameworks/python.section.md>:

  > We only want to test the functionality of a package. In particular, we are not
  > interested in coverage, formatting, and type checking. If pytest fails with
  > `unrecognized arguments: --cov`, add `pytest-cov-stub` to `nativeCheckInputs`
  > rather than `pytest-cov`.

- I added `tomli` as an explicit test dependency, as it's now needed for `test_import_tomli_for_python_310`.
  We actually previously pulled in tomli through the `pytest-cov` dependency
  (that's actually [a separate bug](https://github.com/NixOS/nixpkgs/pull/588460)), but we use `pytest-cov-stub` now (see above).

(cherry picked from commit 1b33887733e35fe3ab8f8983bd903239ea9b1f4e)
---
 pkgs/by-name/sc/scantpaper/package.nix | 63 ++++++++++++++++----------
 1 file changed, 40 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index ac26f8a5c81a..508a28f0020e 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -2,17 +2,18 @@
   lib,
   python3,
   fetchFromGitHub,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
 
   # libs
   gobject-introspection,
-  goocanvas_2,
   unpaper,
   djvulibre,
   libtiff,
   qpdf,
 
   # tests
+  appstream,
+  dejavu_fonts,
   writableTmpDirAsHomeHook,
   xvfb,
   imagemagickBig,
@@ -33,14 +34,14 @@ let
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "scantpaper";
-  version = "3.0.11";
+  version = "4.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "carygravel";
     repo = "scantpaper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6zjIEwDHdOIAIucV4T/zY10F80nQNOgnRkA+i2n7Sng=";
+    hash = "sha256-sn8VvMSMyWaEWhEHQrIUlW9BXGG9dnIKwgpsUkPd74s=";
   };
 
   dontWrapGApps = true;
@@ -49,51 +50,67 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   '';
 
   postPatch = ''
-    # disable formatting check, which breaks on Black version change
-    substituteInPlace pyproject.toml \
-      --replace "--black" ""
+    # `test_qbfox_fc_match_fallback` assumes `/usr/share/fonts/truetype/`
+    # exists with a handful of fonts in it. This one font is enough to make
+    # the test happy.
+    substituteInPlace src/scantpaper/tests/test_conftest_helpers.py \
+      --replace-fail "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf" "${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf"
   '';
 
   build-system = with python3.pkgs; [
     setuptools
   ];
 
-  dependencies =
-    (with python3.pkgs; [
-      img2pdf
-      ocrmypdf
-      pycairo
-      pygobject3
-      sane
-      tesserocr
-      python-iso639
-    ])
-    ++ [
-      goocanvas_2
-    ];
+  dependencies = with python3.pkgs; [
+    img2pdf
+    ocrmypdf
+    pikepdf
+    pycairo
+    pygobject3
+    python-iso639
+    sane
+    tesserocr
+    typing-extensions
+  ];
 
   nativeBuildInputs = [
-    wrapGAppsHook3
+    wrapGAppsHook4
     gobject-introspection
     writableTmpDirAsHomeHook
   ];
 
+  disabledTestPaths = [
+    # In nixpkgs, we only want to test the functionality of a package,
+    # not coverage, formatting, or type checking.
+    "dev/tests/test_check_test_coverage.py"
+  ];
+
   nativeCheckInputs =
     (with python3.pkgs; [
+      polib
       pytestCheckHook
-      pytest-cov # segfault with pytest-cov-stub
+      pytest-cov-stub
       pytest-mock
       pytest-xvfb
       pytest-timeout
+      tomli
     ])
     ++ [
       xvfb
       imagemagickBig # "big" version needed for text rendering in tests
       poppler-utils
       ghostscript
+      appstream # Provides `appstreamcli` used by `test_appstream_validate`.
     ]
     ++ runtimeExecDeps;
 
+  preInstallCheck = ''
+    # Some tests exercise gtk code that expects to find the relevant gsettings schemas.
+    # This is a simplified version of what wrapGAppsHook4 does. There's no good way to compose
+    # that with pytestCheckHook, though.
+    export XDG_DATA_DIRS=$GSETTINGS_SCHEMAS_PATH:$XDG_DATA_DIRS
+  '';
+
   makeWrapperArgs = [
     "--prefix"
     "PATH"
@@ -103,7 +120,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   postInstall = ''
     install -Dm644 \
-      icons/hicolor/scalable/apps/scantpaper.svg \
+      src/scantpaper/icons/hicolor/scalable/apps/scantpaper.svg \
       $out/share/icons/hicolor/scalable/apps/scantpaper.svg
 
     install -Dm444 \
