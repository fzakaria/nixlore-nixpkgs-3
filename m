From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv doc: document noErrorBuildTop
Date: Mon, 19 Dec 2016 21:47:30 +0000
Message-ID: <21287.patch.8424941d6e55@nixpkgs.nixlore.dev>
In-Reply-To: <21287@nixpkgs.nixlore.dev>
References: <21287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21287/commits/8424941d6e55f07028ba9409ba80bc4c6edf952d
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 68441ea9393a..34566dc9988d 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -1008,6 +1008,15 @@ installcheck</command>.</para>
     in the derivation to enable install checks.</para></listitem>
   </varlistentry>
 
+  <varlistentry>
+    <term><varname>noErrorBuildTop</varname></term>
+    <listitem><para>Allow outputs to capture references to the build
+    directory.  Normally, all outputs are scanned for references to
+    the build directory and the build aborted if any are found.  Such
+    references are most likely accidental and may make the build
+    non-reproducible.</para></listitem>
+  </varlistentry>
+
   <varlistentry>
     <term><varname>preInstallCheck</varname></term>
     <listitem><para>Hook executed at the start of the installCheck
