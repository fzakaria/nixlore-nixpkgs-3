From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doc/builders/trivial-builders: added runCommandLocal docs
Date: Fri, 29 Nov 2019 15:32:03 +0000
Message-ID: <74642.patch.977ec41fa687@nixpkgs.nixlore.dev>
In-Reply-To: <74642@nixpkgs.nixlore.dev>
References: <74642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74642/commits/977ec41fa68765182f65e5617fca3dad5dfd9ed4
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link in the note points to the `id` added in
https://github.com/NixOS/nix/pull/3255, so it might take some time to
start working correctly.
---
 doc/builders/trivial-builders.xml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/doc/builders/trivial-builders.xml b/doc/builders/trivial-builders.xml
index df0e38da1aa2..18d1f9701a43 100644
--- a/doc/builders/trivial-builders.xml
+++ b/doc/builders/trivial-builders.xml
@@ -50,6 +50,19 @@
     </para>
    </listitem>
   </varlistentry>
+  <varlistentry>
+   <term>
+    <literal>runCommandLocal</literal>, <literal>runCommandCCLocal</literal>
+   </term>
+   <listitem>
+    <para>
+     Variants of <literal>runCommand</literal> and <literal>runCommandCC</literal> that force the derivation to be built locally, it is not substituted. This is intended for very cheap commands (&lt;1s execution time). It saves on the network roundrip and can speed up a build.
+    </para>
+    <note><para>
+      This sets <link xlink:href="https://nixos.org/nix/manual/#adv-attr-allowSubstitutes"><literal>allowSubstitutes</literal> to <literal>false</literal></link>, so only use <literal>runCommandLocal</literal> if you are certain the user will always have a builder for the <literal>system</literal> of the derivation. This should be true for most trivial use cases (e.g. just copying some files to a different location or adding symlinks), because there the <literal>system</literal> is usually the same as <literal>builtins.currentSystem</literal>.
+    </para></note>
+   </listitem>
+  </varlistentry>
   <varlistentry>
    <term>
     <literal>writeTextFile</literal>, <literal>writeText</literal>, <literal>writeTextDir</literal>, <literal>writeScript</literal>, <literal>writeScriptBin</literal>
