From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc/languages-frameworks/qt.xml: Fix apparent merge conflict
Date: Tue, 08 Oct 2019 01:09:03 +0000
Message-ID: <70691.patch.5e2a11d79a64@nixpkgs.nixlore.dev>
In-Reply-To: <70691@nixpkgs.nixlore.dev>
References: <70691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70691/commits/5e2a11d79a645f0398dd0ca8720dc53e7f0e26a9
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/qt.xml | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/doc/languages-frameworks/qt.xml b/doc/languages-frameworks/qt.xml
index ed7baf11a06e..55add420ff44 100644
--- a/doc/languages-frameworks/qt.xml
+++ b/doc/languages-frameworks/qt.xml
@@ -85,18 +85,6 @@ mkDerivation {
   </para>
  </note>
 
- <para>
-  Libraries are built with every available version of Qt. Use the <literal>meta.broken</literal> attribute to disable the package for unsupported Qt versions:
-<programlisting>
-mkDerivation {
-  # ...
-
-  # Disable this library with Qt &lt; 5.9.0
-  meta.broken = builtins.compareVersions qtbase.version "5.9.0" &lt; 0;
-}
-</programlisting>
- </para>
-
  <formalpara>
   <title>Adding a library to Nixpkgs</title>
   <para>
@@ -120,6 +108,18 @@ mkDerivation {
   </para>
  </formalpara>
 
+ <para>
+  Libraries are built with every available version of Qt. Use the <literal>meta.broken</literal> attribute to disable the package for unsupported Qt versions:
+<programlisting>
+mkDerivation {
+  # ...
+
+  # Disable this library with Qt &lt; 5.9.0
+  meta.broken = builtins.compareVersions qtbase.version "5.9.0" &lt; 0;
+}
+</programlisting>
+ </para>
+
  <formalpara>
   <title>Adding an application to Nixpkgs</title>
   <para>
