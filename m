From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multiple-outputs: always build static libraries
Date: Wed, 13 Jun 2018 16:38:48 +0000
Message-ID: <41935.patch.7ba86ce7481e@nixpkgs.nixlore.dev>
In-Reply-To: <41935@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935/commits/7ba86ce7481e4100ee5ccc2052b7f4035c93873f
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using multiple outputs we can easily build static libraries. This is a proposal to always statically link things. Needs testing & discussion before merging.

/cc @orivej @nlewo @xeji
---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index d43b18776742..a84cc0352f23 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -2,6 +2,7 @@
 preConfigureHooks+=(_multioutConfig)
 preFixupHooks+=(_multioutDocs)
 preFixupHooks+=(_multioutDevs)
+preFixupHooks+=(_multioutStatic)
 postFixupHooks+=(_multioutPropagateDev)
 
 # Assign the first string containing nonempty variable to the variable named $1
@@ -37,6 +38,9 @@ _overrideFirst outputInclude "$outputDev"
 # so-libs are often among the main things to keep, and so go to $out
 _overrideFirst outputLib "lib" "out"
 
+# statically linked libraries
+_overrideFirst outputStatic "static" "lib" "out"
+
 _overrideFirst outputDoc "doc" "out"
 _overrideFirst outputDevdoc "devdoc" REMOVE # documentation for developers
 # man and info pages are small and often useful to distribute with binaries
@@ -73,6 +77,7 @@ _multioutConfig() {
         --docdir=${!outputDoc}/share/doc/${shareDocName} \
         --libdir=${!outputLib}/lib --libexecdir=${!outputLib}/libexec \
         --localedir=${!outputLib}/share/locale \
+        --enable-static \
         $configureFlags"
 
     installFlags="\
@@ -164,6 +169,11 @@ _multioutDevs() {
     done
 }
 
+_multioutStatic() {
+    if [ "$outputs" = "out" ] || [ -z "${moveToStatic-1}" ]; then return; fi;
+    find lib -name "*.a" -exec moveToOutput "{}" "${!outputStatic}"
+}
+
 # Make the "dev" propagate other outputs needed for development.
 _multioutPropagateDev() {
     if [ "$outputs" = "out" ]; then return; fi;
