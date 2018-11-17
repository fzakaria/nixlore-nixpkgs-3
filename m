From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: 7.2.10 -> 7.2.12, 7.1.22 -> 7.1.24
Date: Sat, 17 Nov 2018 15:44:41 +0000
Message-ID: <50511.patch.d0bdf4d8cf2c@nixpkgs.nixlore.dev>
In-Reply-To: <50511@nixpkgs.nixlore.dev>
References: <50511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50511/commits/d0bdf4d8cf2c649fc779930d0cf0f549cbd01730
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also make Darwin align itself to Linux versions, due to CVE-2018-17082
forcing our hand on this. This means Darwin must compile without intl.
---
 nixos/doc/manual/release-notes/rl-1903.xml    |  7 +++
 pkgs/development/interpreters/php/default.nix | 62 +++++++++----------
 2 files changed, 38 insertions(+), 31 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 49f475913d8a..23f3f25fd94a 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -233,6 +233,13 @@
      options.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     PHP on Darwin no longer comes with the <literal>intl</literal> extension,
+     as there is a known security vulnerability on the latest version of
+     <literal>intl</literal> for PHP that supports Darwin.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index f9938de6f59d..07d69deec2a3 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -8,6 +8,28 @@
 
 with lib;
 
+# Because of an upstream bug: https://bugs.php.net/bug.php?id=76826
+# We can't enable the intl extensions for Darwin, due to CVE-2018-17082
+# forcing us to use recent versions.
+#
+# The bug so far is present in:
+#  * 7.1.21, 7.1.22, 7.1.23, 7.1.24
+#  * 7.2.9,  7.2.10, 7.2.11, 7.2.12
+#
+# Once it will be fixed, we will be able to remove the two specificities
+# between Darwin and intl here.
+
+assert (assertMsg ((config.php.intl or false) -> !stdenv.isDarwin) ''
+  PHP does not support the intl extension on Darwin for recent versions of PHP.
+  Please set `php.intl = false;` in your nixpkgs configuration:
+  `nixpkgs.config.php.intl = false;` in `/etc/nixos/configuration.nix` for
+  NixOS, and `php.intl = false;` in `~/.config/nixpkgs/config.nix` for
+  non-NixOS.
+  If you would prefer to keep an old version of PHP with intl, please be aware
+  that it has known security vulnerabilities. If you really want to do it,
+  please see this wiki page: https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs
+'');
+
 let
   generic =
   { version
@@ -37,7 +59,7 @@ let
   , opensslSupport ? config.php.openssl or true
   , mbstringSupport ? config.php.mbstring or true
   , gdSupport ? config.php.gd or true
-  , intlSupport ? config.php.intl or true
+  , intlSupport ? config.php.intl or (!stdenv.isDarwin)
   , exifSupport ? config.php.exif or true
   , xslSupport ? config.php.xsl or false
   , mcryptSupport ? config.php.mcrypt or true
@@ -223,35 +245,13 @@ let
     };
 
 in {
-  # Because of an upstream bug: https://bugs.php.net/bug.php?id=76826
-  # We can't update the darwin versions because they simply don't compile at
-  # all due to a bug in the intl extensions.
-  #
-  # The bug so far is present in 7.1.21, 7.1.22, 7.1.23, 7.2.9, 7.2.10, 7.2.11.
-
-  php71 = generic (
-    if stdenv.isDarwin then
-      {
-        version = "7.1.20";
-        sha256 = "0i8xd6p4zdg8fl6f0j430raanlshsshr3s3jlm72b0gvi1n4f6rs";
-      }
-    else
-      {
-        version = "7.1.23";
-        sha256 = "0jyc5q666xh808sgy78cfylkhy5ma2zdg88jlxhagyphv23aly9d";
-      }
-  );
+  php71 = generic {
+    version = "7.1.24";
+    sha256 = "02qy76krbdhlbkzs9k1sa5mgmj0qnbb8gcf1j3q0cq3z7kkj9pk6";
+  };
 
-  php72 = generic (
-    if stdenv.isDarwin then
-      {
-        version = "7.2.8";
-        sha256 = "1rky321gcvjm0npbfd4bznh36an0y14viqcvn4yzy3x643sni00z";
-      }
-    else
-      {
-        version = "7.2.11";
-        sha256 = "1idlv04j1l2d0bn5nvfrapcpjh6ayj1n4y80lqvnp5h75m07y3aa";
-      }
-  );
+  php72 = generic {
+    version = "7.2.12";
+    sha256 = "1dpnbsv4bdlc5v40ddddi971f456jp1qrn89w5di1dj70g1c895p";
+  };
 }
