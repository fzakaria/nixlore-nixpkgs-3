From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: Don't link python3 executables if they don't exist
Date: Sun, 13 Aug 2017 11:33:17 +0000
Message-ID: <28230.patch.b92a0c25e884@nixpkgs.nixlore.dev>
In-Reply-To: <28230@nixpkgs.nixlore.dev>
References: <28230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28230/commits/b92a0c25e8843b2bcdd6cf268dbf05bfc4fe276d
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means that if python is built without pip we don't try to link pip3 -> pip
---
 .../interpreters/python/cpython/3.4/default.nix  | 16 ++++++++++------
 .../interpreters/python/cpython/3.5/default.nix  | 16 ++++++++++------
 .../interpreters/python/cpython/3.6/default.nix  | 16 ++++++++++------
 3 files changed, 30 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/3.4/default.nix b/pkgs/development/interpreters/python/cpython/3.4/default.nix
index e188e7ff48a4..540120ad5220 100644
--- a/pkgs/development/interpreters/python/cpython/3.4/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.4/default.nix
@@ -125,13 +125,17 @@ in stdenv.mkDerivation {
     # We're also not interested in building Windows installers.
     find "$out" -name 'wininst*.exe' | xargs -r rm -f
 
+    linkIfExists () {
+      if [ -e "$1" ]; then ln -s "$1" "$2"; fi
+    }
+
     # Use Python3 as default python
-    ln -s "$out/bin/idle3" "$out/bin/idle"
-    ln -s "$out/bin/pip3" "$out/bin/pip"
-    ln -s "$out/bin/pydoc3" "$out/bin/pydoc"
-    ln -s "$out/bin/python3" "$out/bin/python"
-    ln -s "$out/bin/python3-config" "$out/bin/python-config"
-    ln -s "$out/lib/pkgconfig/python3.pc" "$out/lib/pkgconfig/python.pc"
+    linkIfExists "$out/bin/idle3" "$out/bin/idle"
+    linkIfExists "$out/bin/pip3" "$out/bin/pip"
+    linkIfExists "$out/bin/pydoc3" "$out/bin/pydoc"
+    linkIfExists "$out/bin/python3" "$out/bin/python"
+    linkIfExists "$out/bin/python3-config" "$out/bin/python-config"
+    linkIfExists "$out/lib/pkgconfig/python3.pc" "$out/lib/pkgconfig/python.pc"
 
     # Get rid of retained dependencies on -dev packages, and remove
     # some $TMPDIR references to improve binary reproducibility.
diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
index 82db26960bcf..fe225fb88d4a 100644
--- a/pkgs/development/interpreters/python/cpython/3.5/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.5/default.nix
@@ -119,13 +119,17 @@ in stdenv.mkDerivation {
     # We're also not interested in building Windows installers.
     find "$out" -name 'wininst*.exe' | xargs -r rm -f
 
+    linkIfExists () {
+      if [ -e "$1" ]; then ln -s "$1" "$2"; fi
+    }
+
     # Use Python3 as default python
-    ln -s "$out/bin/idle3" "$out/bin/idle"
-    ln -s "$out/bin/pip3" "$out/bin/pip"
-    ln -s "$out/bin/pydoc3" "$out/bin/pydoc"
-    ln -s "$out/bin/python3" "$out/bin/python"
-    ln -s "$out/bin/python3-config" "$out/bin/python-config"
-    ln -s "$out/lib/pkgconfig/python3.pc" "$out/lib/pkgconfig/python.pc"
+    linkIfExists "$out/bin/idle3" "$out/bin/idle"
+    linkIfExists "$out/bin/pip3" "$out/bin/pip"
+    linkIfExists "$out/bin/pydoc3" "$out/bin/pydoc"
+    linkIfExists "$out/bin/python3" "$out/bin/python"
+    linkIfExists "$out/bin/python3-config" "$out/bin/python-config"
+    linkIfExists "$out/lib/pkgconfig/python3.pc" "$out/lib/pkgconfig/python.pc"
 
     # Get rid of retained dependencies on -dev packages, and remove
     # some $TMPDIR references to improve binary reproducibility.
diff --git a/pkgs/development/interpreters/python/cpython/3.6/default.nix b/pkgs/development/interpreters/python/cpython/3.6/default.nix
index 7e05a0ce61c9..87a74d101637 100644
--- a/pkgs/development/interpreters/python/cpython/3.6/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.6/default.nix
@@ -123,13 +123,17 @@ in stdenv.mkDerivation {
     # We're also not interested in building Windows installers.
     find "$out" -name 'wininst*.exe' | xargs -r rm -f
 
+    linkIfExists () {
+      if [ -e "$1" ]; then ln -s "$1" "$2"; fi
+    }
+
     # Use Python3 as default python
-    ln -s "$out/bin/idle3" "$out/bin/idle"
-    ln -s "$out/bin/pip3" "$out/bin/pip"
-    ln -s "$out/bin/pydoc3" "$out/bin/pydoc"
-    ln -s "$out/bin/python3" "$out/bin/python"
-    ln -s "$out/bin/python3-config" "$out/bin/python-config"
-    ln -s "$out/lib/pkgconfig/python3.pc" "$out/lib/pkgconfig/python.pc"
+    linkIfExists "$out/bin/idle3" "$out/bin/idle"
+    linkIfExists "$out/bin/pip3" "$out/bin/pip"
+    linkIfExists "$out/bin/pydoc3" "$out/bin/pydoc"
+    linkIfExists "$out/bin/python3" "$out/bin/python"
+    linkIfExists "$out/bin/python3-config" "$out/bin/python-config"
+    linkIfExists "$out/lib/pkgconfig/python3.pc" "$out/lib/pkgconfig/python.pc"
 
     # Get rid of retained dependencies on -dev packages, and remove
     # some $TMPDIR references to improve binary reproducibility.
