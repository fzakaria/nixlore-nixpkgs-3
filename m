From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] scantpaper: remove test font path patches
Date: Sun, 15 Nov 2026 04:45:26 +0000
Message-ID: <588469.patch.37e841421f45@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469/commits/37e841421f457eabe4bea4123374d41b9cde765d
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream responded to [my issue](https://github.com/carygravel/scantpaper/issues/112#event-37605359054)
and added a configurable `SCANTPAPER_TEST_FONT` environment variable for
us. Their implementation of `resolve_test_font_path` [uses `fc-match` to first
search for a font](https://github.com/carygravel/scantpaper/blob/a23f2ba867398bac427f60bd3ca8a4c37bd67257/src/scantpaper/conftest.py#L126),
which is good enough for us, so we don't even have to set this `SCANTPAPER_TEST_FONT` variable!
In the build sandbox:

```console
bash-5.3$ fc-match '--format=%{file}' "sans:style=Regular"
Fontconfig error: Cannot load default config file: File not found
/nix/store/gfi0sgm9mgyc5kmm36p5h7mq84pxw9yl-dejavu-fonts-minimal-2.37/share/fonts/truetype/DejaVuSans.ttfbash-5.3$ fc-match '--format=%{file}' "sans:style=Regular"
```
---
 pkgs/by-name/sc/scantpaper/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index 36c7bbf5a5f0..1b32b0262b46 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  fetchpatch,
   wrapGAppsHook4,
 
   # libs
@@ -18,7 +19,6 @@
 
   # tests
   appstream,
-  dejavu_fonts,
   writableTmpDirAsHomeHook,
   xvfb,
   imagemagickBig,
@@ -59,21 +59,19 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-ZJSl2W8tDu/SPfiyptt9WCqyndxJeiVk91/E16h98Zw=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "✅ make the test font configurable";
+      url = "https://github.com/carygravel/scantpaper/commit/a23f2ba867398bac427f60bd3ca8a4c37bd67257.patch";
+      hash = "sha256-cOW1TGBpTqmP+ZrL1mEL+a4cW0rUge308FAah6lZ5wk=";
+    })
+  ];
+
   dontWrapGApps = true;
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  postPatch = ''
-    # scantpaper hardcodes `/usr/share/fonts/` in a few places.
-    # Patching it works, but is annoying as they keep adding new tests with that.
-    # We've asked upstream for help with this here: <https://github.com/carygravel/scantpaper/issues/112>.
-    substituteInPlace src/scantpaper/tests/test_conftest_helpers.py \
-      --replace-fail "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf" "${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf"
-    substituteInPlace src/scantpaper/tests/test_1111_save_pdf.py \
-      --replace-fail "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf" "${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf"
-  '';
-
   build-system = with python3.pkgs; [
     setuptools
   ];
