From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] doc/languages-frameworks/qt.xml: Don't describe unsupported configurations
Date: Tue, 08 Oct 2019 01:09:02 +0000
Message-ID: <70691.patch.5140dc83c898@nixpkgs.nixlore.dev>
In-Reply-To: <70691@nixpkgs.nixlore.dev>
References: <70691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70691/commits/5140dc83c898f1efe11c82260ec3730e8509c5d8
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/qt.xml | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/doc/languages-frameworks/qt.xml b/doc/languages-frameworks/qt.xml
index a0f513b684af..ed7baf11a06e 100644
--- a/doc/languages-frameworks/qt.xml
+++ b/doc/languages-frameworks/qt.xml
@@ -38,7 +38,6 @@ mkDerivationWith myDeriver {
   # ...
 }
 </programlisting>
-    If you cannot use <literal>mkDerivationWith</literal>, please refer to <xref linkend='qt-runtime-dependencies' />.
    </para>
   </callout>
   <callout arearefs='qt-default-nix-co-3'>
@@ -51,14 +50,7 @@ mkDerivationWith myDeriver {
  <formalpara xml:id='qt-runtime-dependencies'>
   <title>Locating runtime dependencies</title>
   <para>
-   Qt applications need to be wrapped to find runtime dependencies. If you cannot use <literal>mkDerivation</literal> or <literal>mkDerivationWith</literal> above, include <literal>wrapQtAppsHook</literal> in <literal>nativeBuildInputs</literal>:
-<programlisting>
-stdenv.mkDerivation {
-  # ...
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-}
-</programlisting>
+   Qt applications need to be wrapped to find runtime dependencies. A hook <literal>wrapQtAppsHook</literal> is provided by <literal>mkDerivation</literal> and <literal>mkDerivationWith</literal> to produce the wrappers. In most cases, the hook works automatically, but for the remaining cases, its settings are described below.
   </para>
  </formalpara>
 
