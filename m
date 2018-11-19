From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] doc: move checkInputs to check phase section
Date: Mon, 19 Nov 2018 05:24:34 +0000
Message-ID: <50674.patch.b01613c9cedd@nixpkgs.nixlore.dev>
In-Reply-To: <50674@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674/commits/b01613c9cedd673e834251aadb3f1e2039d961b4
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes more sense in context.
---
 doc/stdenv.xml | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 5458b5d31811..e0d97e42e4cd 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -1203,17 +1203,6 @@ passthru = {
       </para>
      </listitem>
     </varlistentry>
-    <varlistentry>
-     <term>
-      <varname>checkInputs</varname>
-     </term>
-     <listitem>
-      <para>
-       A list of dependencies used by the phase. This gets included in
-       <varname>buildInputs</varname> when <varname>doCheck</varname> is set.
-      </para>
-     </listitem>
-    </varlistentry>
     <varlistentry>
      <term>
       <varname>makeFlags</varname>
@@ -1363,6 +1352,18 @@ makeFlagsArray=(CFLAGS="-O0 -g" LDFLAGS="-lfoo -lbar")
       </para>
      </listitem>
     </varlistentry>
+    <varlistentry>
+     <term>
+      <varname>checkInputs</varname>
+     </term>
+     <listitem>
+      <para>
+       A list of dependencies used by the phase. This gets included in
+       <varname>nativeBuildInputs</varname> when <varname>doCheck</varname> is
+       set.
+      </para>
+     </listitem>
+    </varlistentry>
     <varlistentry>
      <term>
       <varname>preCheck</varname>
