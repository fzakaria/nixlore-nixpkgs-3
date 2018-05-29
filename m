From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] meta: introduce `releaseNews` meta-attribute
Date: Tue, 29 May 2018 17:03:38 +0000
Message-ID: <41215.patch.5ae83615ff33@nixpkgs.nixlore.dev>
In-Reply-To: <41215@nixpkgs.nixlore.dev>
References: <41215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41215/commits/5ae83615ff33445475f5f505423dc361fda0eedd
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handy for maintainers, but can be used in future by proactive
automated package update detectors.

While here, replaced http:// -> https:// in doc/meta.nix
---
 doc/meta.xml                                  | 20 ++++++++++++++-----
 .../instant-messengers/zoom-us/default.nix    |  1 +
 pkgs/stdenv/generic/check-meta.nix            |  1 +
 3 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/doc/meta.xml b/doc/meta.xml
index ab6befd4381c..a20cce8c1240 100644
--- a/doc/meta.xml
+++ b/doc/meta.xml
@@ -14,7 +14,7 @@ meta = with stdenv.lib; {
     GNU Hello is a program that prints "Hello, world!" when you run it.
     It is fully customizable.
   '';
-  homepage = http://www.gnu.org/software/hello/manual/;
+  homepage = https://www.gnu.org/software/hello/manual/;
   license = licenses.gpl3Plus;
   maintainers = [ maintainers.eelco ];
   platforms = platforms.all;
@@ -35,11 +35,11 @@ $ nix-env -qa hello --json
     "hello": {
         "meta": {
             "description": "A program that produces a familiar, friendly greeting",
-            "homepage": "http://www.gnu.org/software/hello/manual/",
+            "homepage": "https://www.gnu.org/software/hello/manual/",
             "license": {
                 "fullName": "GNU General Public License version 3 or later",
                 "shortName": "GPLv3+",
-                "url": "http://www.fsf.org/licensing/licenses/gpl.html"
+                "url": "https://www.fsf.org/licensing/licenses/gpl.html"
             },
             "longDescription": "GNU Hello is a program that prints \"Hello, world!\" when you run it.\nIt is fully customizable.\n",
             "maintainers": [
@@ -131,7 +131,7 @@ hello-2.3  A program that produces a familiar, friendly greeting
     <listitem>
      <para>
       The package’s homepage. Example:
-      <literal>http://www.gnu.org/software/hello/manual/</literal>
+      <literal>https://www.gnu.org/software/hello/</literal>
      </para>
     </listitem>
    </varlistentry>
@@ -141,7 +141,17 @@ hello-2.3  A program that produces a familiar, friendly greeting
     <listitem>
      <para>
       The page where a link to the current version can be found. Example:
-      <literal>http://ftp.gnu.org/gnu/hello/</literal>
+      <literal>https://ftp.gnu.org/gnu/hello/</literal>
+     </para>
+    </listitem>
+   </varlistentry>
+   <varlistentry>
+    <term><varname>releaseNews</varname>
+    </term>
+    <listitem>
+     <para>
+      The package’s release news page. May be a link to RSS news feed. Example:
+      <literal>https://savannah.gnu.org/news/atom.php?group=hello</literal>
      </para>
     </listitem>
    </varlistentry>
diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index dd516b6a7341..893c1692edc9 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -104,6 +104,7 @@ in stdenv.mkDerivation {
 
   meta = {
     homepage = https://zoom.us/;
+    releaseNews = "https://support.zoom.us/hc/en-us/articles/205759689-New-Updates-for-Linux";
     description = "zoom.us video conferencing application";
     license = stdenv.lib.licenses.unfree;
     platforms = builtins.attrNames srcs;
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index a5c8ca705231..fa7961cc9c7b 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -151,6 +151,7 @@ let
     platforms = listOf (either str lib.systems.parsedPlatform.types.system);
     hydraPlatforms = listOf str;
     broken = bool;
+    releaseNews = str;
 
     # Weirder stuff that doesn't appear in the documentation?
     knownVulnerabilities = listOf str;
