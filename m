From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/stdenv: how to mkDerivation with no srcs (#23099)
Date: Fri, 17 Mar 2017 01:18:12 +0000
Message-ID: <23971.patch.e19c47d53356@nixpkgs.nixlore.dev>
In-Reply-To: <23971@nixpkgs.nixlore.dev>
References: <23971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23971/commits/e19c47d533561a7815e065a9930ce24292c498fd
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml               | 5 ++++-
 pkgs/stdenv/generic/setup.sh | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index a2530e102ca8..2afe247e2bfe 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -457,7 +457,10 @@ Additional file types can be supported by setting the
   <varlistentry>
     <term><varname>srcs</varname> / <varname>src</varname></term>
     <listitem><para>The list of source files or directories to be
-    unpacked or copied.  One of these must be set.</para></listitem>
+    unpacked or copied.  One of these must be set. To make a
+    derivation with no sources, you can avoid this requirement by
+    setting <literal>unpackPhase = "true";</literal> to replace the
+    default unpack phase with a noop.</para></listitem>
   </varlistentry>
 
   <varlistentry>
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 154fdefd789c..6d047bfd2d5e 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -550,7 +550,7 @@ unpackPhase() {
 
     if [ -z "$srcs" ]; then
         if [ -z "$src" ]; then
-            echo 'variable $src or $srcs should point to the source'
+            echo 'To use the default unpackPhase, the variable $src or $srcs should point to the source. If this derivation has no sources to unpack, you can override the default unpack phase with a noop by setting unpackPhase="true" in the argument to mkDerivation.'
             exit 1
         fi
         srcs="$src"
