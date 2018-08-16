From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc: document noAbsoluteSoname
Date: Thu, 16 Aug 2018 08:36:26 +0000
Message-ID: <45105.patch.e87c9b6349c4@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105/commits/e87c9b6349c4dfcfa85b455f01b5f5d39452cd49
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 94bd7365dd9a..0b5dabb06d27 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -1499,6 +1499,15 @@ installTargets = "install-bin install-doc";</programlisting>
        dependencies.
       </para>
      </listitem>
+     <listitem>
+       <para>
+         On Linux, it uses <command>patchelf</command> on all libraries in
+         the <filename>lib</filename> tree to make the <varname>DT_SONAME</varname>
+         an absolute path to the library. This makes other binaries that
+         link against it access it directly rather than searching through
+         <varname>DT_RUNPATH</varname>, which increases efficiency.
+       </para>
+     </listitem>
      <listitem>
       <para>
        It rewrites the interpreter paths of shell scripts to paths found in
@@ -1621,6 +1630,18 @@ installTargets = "install-bin install-doc";</programlisting>
       </para>
      </listitem>
     </varlistentry>
+    <varlistentry>
+      <term>
+        <varname>noAbsoluteSoname</varname>
+      </term>
+      <listitem>
+        <para>
+          If set, the <varname>DT_SONAME</varname> entries of the shared
+          libraries in the output will be left unmodified. Only applies
+          to Linux.
+        </para>
+      </listitem>
+    </varlistentry>
     <varlistentry>
      <term>
       <varname>dontPatchShebangs</varname>
