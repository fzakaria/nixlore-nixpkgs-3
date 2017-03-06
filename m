From: "Mogria" <m0gr14@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sublime3: use wrapped of bash to fix internal build system
Date: Mon, 06 Mar 2017 18:42:03 +0000
Message-ID: <23561.patch.9c393a03c53a@nixpkgs.nixlore.dev>
In-Reply-To: <23561@nixpkgs.nixlore.dev>
References: <23561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23561/commits/9c393a03c53a169f0236f98c672227ce11f85bb7
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the wrapped version of bash (a symlink to $bash/bin/bash)
with LD_PRELOAD to glibc an relocation error occurs when trying
to run builds from within Sublime Text 3.  See Issue #12011.
---
 pkgs/applications/editors/sublime3/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/sublime3/default.nix b/pkgs/applications/editors/sublime3/default.nix
index c56da9c2271b..00a20f25f875 100644
--- a/pkgs/applications/editors/sublime3/default.nix
+++ b/pkgs/applications/editors/sublime3/default.nix
@@ -1,6 +1,6 @@
 { fetchurl, stdenv, glib, xorg, cairo, gtk2, pango, makeWrapper, openssl, bzip2,
   pkexecPath ? "/run/wrappers/bin/pkexec", libredirect,
-  gksuSupport ? false, gksu, unzip, zip }:
+  gksuSupport ? false, gksu, unzip, zip, bash }:
 
 assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
 assert gksuSupport -> gksu != null;
@@ -33,15 +33,15 @@ in let
     dontPatchELF = true;
     buildInputs = [ makeWrapper ];
 
-    # make exec.py in Default.sublime-package use "/usr/bin/env bash"
-    # instead of "/bin/bash"
+    # make exec.py in Default.sublime-package use own bash with
+    # an LD_PRELOAD instead of "/bin/bash"
     patchPhase = ''
       mkdir Default.sublime-package-fix
       ( cd Default.sublime-package-fix
         ${unzip}/bin/unzip ../Packages/Default.sublime-package > /dev/null
         substituteInPlace "exec.py" --replace \
-          '["/bin/bash"' \
-          '["/usr/bin/env", "bash"'
+          "[\"/bin/bash\"" \
+          "[\"$out/sublime_bash\""
       )
       ${zip}/bin/zip -j Default.sublime-package.zip Default.sublime-package-fix/* > /dev/null
       mv Default.sublime-package.zip Packages/Default.sublime-package
@@ -67,6 +67,12 @@ in let
       mkdir -p $out
       cp -prvd * $out/
 
+      # We can't just call /usr/bin/env bash because a relocation error occurs
+      # when trying to run a build from within Sublime Text
+      ln -s ${bash}/bin/bash $out/sublime_bash
+      wrapProgram $out/sublime_bash \
+        --set LD_PRELOAD "${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"}/libgcc_s.so.1"
+
       wrapProgram $out/sublime_text \
         --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
         --set NIX_REDIRECTS ${builtins.concatStringsSep ":" redirects}
