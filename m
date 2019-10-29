From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:54 +0000
Message-ID: <72244.patch.dcc0a51724c3@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/dcc0a51724c32cce8826e529bf13be853b6119d1
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/debug.org | 15 +++++++++++++++
 doc/functions/debug.xml | 14 --------------
 2 files changed, 15 insertions(+), 14 deletions(-)
 create mode 100644 doc/functions/debug.org
 delete mode 100644 doc/functions/debug.xml

diff --git a/doc/functions/debug.org b/doc/functions/debug.org
new file mode 100644
index 000000000000..9c176170e268
--- /dev/null
+++ b/doc/functions/debug.org
@@ -0,0 +1,15 @@
+* Debugging Nix Expressions
+  :PROPERTIES:
+  :CUSTOM_ID: sec-debug
+  :END:
+
+Nix is a unityped, dynamic language, this means every value can
+potentially appear anywhere. Since it is also non-strict, evaluation
+order and what ultimately is evaluated might surprise you. Therefore it
+is important to be able to debug nix expressions.
+
+In the =lib/debug.nix= file you will find a number of functions that
+help (pretty-)printing values while evaluation is runnnig. You can even
+specify how deep these values should be printed recursively, and
+transform them on the fly. Please consult the docstrings in
+=lib/debug.nix= for usage information.
diff --git a/doc/functions/debug.xml b/doc/functions/debug.xml
deleted file mode 100644
index c27421f12e76..000000000000
--- a/doc/functions/debug.xml
+++ /dev/null
@@ -1,14 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="sec-debug">
- <title>Debugging Nix Expressions</title>
-
- <para>
-  Nix is a unityped, dynamic language, this means every value can potentially appear anywhere. Since it is also non-strict, evaluation order and what ultimately is evaluated might surprise you. Therefore it is important to be able to debug nix expressions.
- </para>
-
- <para>
-  In the <literal>lib/debug.nix</literal> file you will find a number of functions that help (pretty-)printing values while evaluation is runnnig. You can even specify how deep these values should be printed recursively, and transform them on the fly. Please consult the docstrings in <literal>lib/debug.nix</literal> for usage information.
- </para>
-</section>
