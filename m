From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Thu, 02 May 2024 09:13:29 +0000
Message-ID: <67576.c2089978986@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2089978986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased to resolve the conflicts, skimmed the upstream changes and merged the update but for some reason that does not build.

The [previous GIMP revision](https://gitlab.gnome.org/GNOME/gimp/-/commit/ad7a2e53eb72ef471566fa2d0ce9faeec929fbcf) still builds fine if I apply https://gitlab.gnome.org/GNOME/gimp/-/commit/a4f02398188bc36d1808ef802082b3856cc73741 as a patch but the [latest one](https://gitlab.gnome.org/GNOME/gimp/-/commit/254d4270e6084f6794e737c561d9a5460df9df4c) does not. I reverted for that for now.

It appears to fail at running GIMP at build time (https://gitlab.gnome.org/GNOME/gimp/-/commit/354970c0ebb5b2af706b6b5aea16d4a19b2dd0ea makes that failure visible) and at test time.

I tried to bisect it but did not succeed. It resulted in a translation commit that obviously cannot be causing the issue:

Bisection log
```
# bad: [254d4270e6084f6794e737c561d9a5460df9df4c] Updated Italian translation
# good: [ad7a2e53eb72ef471566fa2d0ce9faeec929fbcf] Update Slovenian translation
git bisect start '254d4270e6084f6794e737c561d9a5460df9df4c' 'ad7a2e53eb72ef471566fa2d0ce9faeec929fbcf'
# bad: [220362bf056ed71f2994cb99c5cbc6d370ae8c50] Update Basque translation
git bisect bad 220362bf056ed71f2994cb99c5cbc6d370ae8c50
# bad: [b43a7f5635ad575f63b59e4b2c4d9183df9f529d] Update Slovenian translation
git bisect bad b43a7f5635ad575f63b59e4b2c4d9183df9f529d
# bad: [b43a7f5635ad575f63b59e4b2c4d9183df9f529d] Update Slovenian translation
git bisect bad b43a7f5635ad575f63b59e4b2c4d9183df9f529d
# bad: [521a8613d65138ddff116dc26e82c7095e452798] Update Slovenian translation
git bisect bad 521a8613d65138ddff116dc26e82c7095e452798
# bad: [ed8a4f74105e0db17615873760ce0c4100c3ed76] app: fix a segfault which may happen randomly.
git bisect bad ed8a4f74105e0db17615873760ce0c4100c3ed76
# bad: [91d2d416f19b85dddf0033c48acacf2ce15fbe55] Update Basque translation
git bisect bad 91d2d416f19b85dddf0033c48acacf2ce15fbe55
# bad: [4d56ad943c781b6e0786c2f11a449f58fc0768a7] Revert "Update Persian translation"
git bisect bad 4d56ad943c781b6e0786c2f11a449f58fc0768a7
# bad: [e7695c2b57244d673f1e8db76104c7d92f415e60] plug-ins: Port file-tga widgets to use...
git bisect bad e7695c2b57244d673f1e8db76104c7d92f415e60
# good: [ad2aca633f71e4283a12a609c6356f416dbd9c6c] Update Ukrainian translation
git bisect good ad2aca633f71e4283a12a609c6356f416dbd9c6c
# bad: [be026d4cbafc40965eda9924eedf0fbdcafc7c68] Update Georgian translation
git bisect bad be026d4cbafc40965eda9924eedf0fbdcafc7c68
# bad: [51a511279391010d0381d26a2464c1d7e7ccfe46] Update Slovenian translation
git bisect bad 51a511279391010d0381d26a2464c1d7e7ccfe46
# bad: [d3560e1eb89fea2bbd8471ddceec55bdbbaf7996] Update Georgian translation
git bisect bad d3560e1eb89fea2bbd8471ddceec55bdbbaf7996
# first bad commit: [d3560e1eb89fea2bbd8471ddceec55bdbbaf7996] Update Georgian translation
```Patch to facilitate bisection
```patch
diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index ffb40331d952..ff8229def450 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -89,15 +89,16 @@ in stdenv.mkDerivation (finalAttrs: {
   # We should not use fetchFromGitLab because the build system
   # will complain and mark the build as unsupported when it cannot find
   # .git directory but downloading the whole repo is jus too much.
-  src = fetchFromGitHub rec {
-    name = "gimp-dev-${rev}"; # to make sure the hash is updated
-    owner = "GNOME";
-    repo = "gimp";
-    rev = "254d4270e6084f6794e737c561d9a5460df9df4c";
-    hash = "sha256-dCddCFCRDTT4iY+kepKKu413ezWOMEQ1m4hxBptBCfU=";
-    # For gimp-data containing assets.
-    fetchSubmodules = true;
-  };
+  # src = fetchFromGitHub rec {
+  #   name = "gimp-dev-${rev}"; # to make sure the hash is updated
+  #   owner = "GNOME";
+  #   repo = "gimp";
+  #   rev = "254d4270e6084f6794e737c561d9a5460df9df4c";
+  #   hash = "sha256-dCddCFCRDTT4iY+kepKKu413ezWOMEQ1m4hxBptBCfU=";
+  #   # For gimp-data containing assets.
+  #   fetchSubmodules = true;
+  # };
+  src = /home/jtojnar/Projects/gimp;
 
   patches = [
     # to remove compiler from the runtime closure, reference was retained via
@@ -226,7 +227,7 @@ in stdenv.mkDerivation (finalAttrs: {
     # Requires neweer appstreamcli and not necessary
     "-Dappdata-test=disabled"
     # Not yet packaged.
-    "-Dilbm=disabled"
+    # "-Dilbm=disabled"
   ] ++ lib.optionals stdenv.isDarwin [
     "-Dalsa=disabled"
     "-Djavascript=false"
@@ -250,11 +251,22 @@ in stdenv.mkDerivation (finalAttrs: {
       app/tests/create_test_env.sh \
       tools/gimp-mkenums
 
+    export NIX_CFLAGS_COMPILE=$(echo "$NIX_CFLAGS_COMPILE" | sed "s/ -Wno-incompatible-function-pointer-types//g")
+    echo "====$NIX_CFLAGS_COMPILE"
+
     # Bypass the need for downloading git archive.
-    substitute app/git-version.h.in git-version.h \
-      --subst-var-by GIMP_GIT_VERSION "GIMP_2.99.?-g${builtins.substring 0 10 finalAttrs.src.rev}" \
-      --subst-var-by GIMP_GIT_VERSION_ABBREV "${builtins.substring 0 10 finalAttrs.src.rev}" \
-      --subst-var-by GIMP_GIT_LAST_COMMIT_YEAR "${builtins.head (builtins.match ".+\-unstable-([0-9]{4})-[0-9]{2}-[0-9]{2}" finalAttrs.version)}"
+  '';
+    # substitute app/git-version.h.in git-version.h \
+    #   --subst-var-by GIMP_GIT_VERSION "GIMP_2.99.?-g${builtins.substring 0 10 finalAttrs.src.rev}" \
+    #   --subst-var-by GIMP_GIT_VERSION_ABBREV "${builtins.substring 0 10 finalAttrs.src.rev}" \
+    #   --subst-var-by GIMP_GIT_LAST_COMMIT_YEAR "${builtins.head (builtins.match ".+\-unstable-([0-9]{4})-[0-9]{2}-[0-9]{2}" finalAttrs.version)}"
+
+  preBuild = ''
+    # Generating gimp-data/images/gimp-splash.png using tools/in-build-gimp.sh appears to run gimp, which complains:
+    # Failed to create the data directory '/homeless-shelter/.local/share': Permission denied
+    export HOME="$(mktemp -d)"
+
+    templaterc="$out/etc/gimp/3.0/templaterc"
   '';
 
   preCheck = ''
diff --git a/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch b/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
index 13e37da3bd24..6cb261d84ff0 100644
--- a/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
+++ b/pkgs/applications/graphics/gimp/hardcode-plugin-interpreters.patch
@@ -1,8 +1,8 @@
 --- a/plug-ins/python/pygimp.interp.in
 +++ b/plug-ins/python/pygimp.interp.in
 @@ -2,4 +2,4 @@ python=@PYTHON_PATH@
- python3=@PYTHON_PATH@python.exe
- /usr/bin/python=@PYTHON_PATH@python.exe
- /usr/bin/python3=@PYTHON_PATH@python.exe
+ python3=@PYTHON_PATH@
+ /usr/bin/python=@PYTHON_PATH@
+ /usr/bin/python3=@PYTHON_PATH@
 -:Python:E::py::python3:
 +:Python:E::py::@python_interpreter@:

```
