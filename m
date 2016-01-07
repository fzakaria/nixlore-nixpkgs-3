From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-matplotlib: optionally install tests
Date: Thu, 07 Jan 2016 22:57:26 +0000
Message-ID: <12218.patch.7b164b3acfda@nixpkgs.nixlore.dev>
In-Reply-To: <12218@nixpkgs.nixlore.dev>
References: <12218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12218/commits/7b164b3acfdaec31f4a95424d68aee2ff304b9a5
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests typically are not needed and avoiding their installation by
default saves 55-60MB.
---
 pkgs/development/python-modules/matplotlib/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 152330beac5a..608957d29631 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -5,6 +5,7 @@
 , enableGtk2 ? false, pygtk ? null, gobjectIntrospection
 , enableGtk3 ? false, cairo
 , Cocoa, Foundation, CoreData, cf-private, libobjc, libcxx
+, installTests ? false
 }:
 
 assert enableGhostscript -> ghostscript != null;
@@ -44,6 +45,11 @@ buildPythonPackage rec {
     sed -i 's/TestTinyPages/fails/' lib/matplotlib/sphinxext/tests/test_tinypages.py
     # Transient errors
     sed -i 's/test_invisible_Line_rendering/noop/' lib/matplotlib/tests/test_lines.py
+
+    cat > setup.cfg <<EOF
+    [packages]
+    tests = ${if installTests then "True" else "False"}
+    EOF
   '';
 
   meta = with stdenv.lib; {
