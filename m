From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:34 +0000
Message-ID: <72244.patch.6f354c9d9efa@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/6f354c9d9efaa646f4c2c88062b8f95490fe9a05
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/kakoune.org | 14 ++++++++++++++
 doc/builders/packages/kakoune.xml | 14 --------------
 2 files changed, 14 insertions(+), 14 deletions(-)
 create mode 100644 doc/builders/packages/kakoune.org
 delete mode 100644 doc/builders/packages/kakoune.xml

diff --git a/doc/builders/packages/kakoune.org b/doc/builders/packages/kakoune.org
new file mode 100644
index 000000000000..503555563a72
--- /dev/null
+++ b/doc/builders/packages/kakoune.org
@@ -0,0 +1,14 @@
+* Kakoune
+  :PROPERTIES:
+  :CUSTOM_ID: sec-kakoune
+  :END:
+
+Kakoune can be built to autoload plugins:
+
+#+BEGIN_EXAMPLE
+  (kakoune.override {
+    configure = {
+      plugins = with pkgs.kakounePlugins; [ parinfer-rust ];
+    };
+  })
+#+END_EXAMPLE
diff --git a/doc/builders/packages/kakoune.xml b/doc/builders/packages/kakoune.xml
deleted file mode 100644
index 728d40dacc92..000000000000
--- a/doc/builders/packages/kakoune.xml
+++ /dev/null
@@ -1,14 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-kakoune">
- <title>Kakoune</title>
-
- <para>
-  Kakoune can be built to autoload plugins:
-<programlisting>(kakoune.override {
-  configure = {
-    plugins = with pkgs.kakounePlugins; [ parinfer-rust ];
-  };
-})</programlisting>
- </para>
-</section>
