From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:56 +0000
Message-ID: <72244.patch.1b51f3eff810@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/1b51f3eff810d294259db48d875c18bdc6e99acd
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/library.org |  7 +++++++
 doc/functions/library.xml | 28 ----------------------------
 2 files changed, 7 insertions(+), 28 deletions(-)
 create mode 100644 doc/functions/library.org
 delete mode 100644 doc/functions/library.xml

diff --git a/doc/functions/library.org b/doc/functions/library.org
new file mode 100644
index 000000000000..5fac4db15370
--- /dev/null
+++ b/doc/functions/library.org
@@ -0,0 +1,7 @@
+* Nixpkgs Library Functions
+  :PROPERTIES:
+  :CUSTOM_ID: sec-functions-library
+  :END:
+
+Nixpkgs provides a standard library at =pkgs.lib=, or through
+=import <nixpkgs/lib>=.
diff --git a/doc/functions/library.xml b/doc/functions/library.xml
deleted file mode 100644
index 6ffb944b5a60..000000000000
--- a/doc/functions/library.xml
+++ /dev/null
@@ -1,28 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="sec-functions-library">
- <title>Nixpkgs Library Functions</title>
-
- <para>
-  Nixpkgs provides a standard library at <varname>pkgs.lib</varname>, or through <code>import &lt;nixpkgs/lib&gt;</code>.
- </para>
-
- <xi:include href="./library/asserts.xml" />
-
- <xi:include href="./library/attrsets.xml" />
-
-<!-- These docs are generated via nixdoc. To add another generated
-      library function file to this list, the file
-      `lib-function-docs.nix` must also be updated. -->
-
- <xi:include href="./library/generated/strings.xml" />
-
- <xi:include href="./library/generated/trivial.xml" />
-
- <xi:include href="./library/generated/lists.xml" />
-
- <xi:include href="./library/generated/debug.xml" />
-
- <xi:include href="./library/generated/options.xml" />
-</section>
