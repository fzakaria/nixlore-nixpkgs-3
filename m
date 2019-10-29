From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:32 +0000
Message-ID: <72244.patch.60c5614bc7cd@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/60c5614bc7cd97d9f8e417dba27c138676e8522c
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/ibus.org | 66 ++++++++++++++++++++++++++++++++++
 doc/builders/packages/ibus.xml | 57 -----------------------------
 2 files changed, 66 insertions(+), 57 deletions(-)
 create mode 100644 doc/builders/packages/ibus.org
 delete mode 100644 doc/builders/packages/ibus.xml

diff --git a/doc/builders/packages/ibus.org b/doc/builders/packages/ibus.org
new file mode 100644
index 000000000000..f251004c9620
--- /dev/null
+++ b/doc/builders/packages/ibus.org
@@ -0,0 +1,66 @@
+* ibus-engines.typing-booster
+  :PROPERTIES:
+  :CUSTOM_ID: sec-ibus-typing-booster
+  :END:
+
+This package is an ibus-based completion method to speed up typing.
+
+** Activating the engine
+   :PROPERTIES:
+   :CUSTOM_ID: sec-ibus-typing-booster-activate
+   :END:
+
+IBus needs to be configured accordingly to activate =typing-booster=.
+The configuration depends on the desktop manager in use. For detailed
+instructions, please refer to the
+[[https://mike-fabian.github.io/ibus-typing-booster/documentation.html][upstream
+docs]].
+
+On NixOS you need to explicitly enable =ibus= with given engines before
+customizing your desktop to use =typing-booster=. This can be achieved
+using the =ibus= module:
+
+#+BEGIN_EXAMPLE
+  { pkgs, ... }: {
+    i18n.inputMethod = {
+      enabled = "ibus";
+      ibus.engines = with pkgs.ibus-engines; [ typing-booster ];
+    };
+  }
+#+END_EXAMPLE
+
+** Using custom hunspell dictionaries
+   :PROPERTIES:
+   :CUSTOM_ID: sec-ibus-typing-booster-customize-hunspell
+   :END:
+
+The IBus engine is based on =hunspell= to support completion in many
+languages. By default the dictionaries =de-de=, =en-us=, =fr-moderne=
+=es-es=, =it-it=, =sv-se= and =sv-fi= are in use. To add another
+dictionary, the package can be overridden like this:
+
+#+BEGIN_EXAMPLE
+  ibus-engines.typing-booster.override {
+    langs = [ "de-at" "en-gb" ];
+  }
+#+END_EXAMPLE
+
+/Note: each language passed to =langs= must be an attribute name in
+=pkgs.hunspellDicts=./
+
+** Built-in emoji picker
+   :PROPERTIES:
+   :CUSTOM_ID: sec-ibus-typing-booster-emoji-picker
+   :END:
+
+The =ibus-engines.typing-booster= package contains a program named
+=emoji-picker=. To display all emojis correctly, a special font such as
+=noto-fonts-emoji= is needed:
+
+On NixOS it can be installed using the following expression:
+
+#+BEGIN_EXAMPLE
+  { pkgs, ... }: {
+    fonts.fonts = with pkgs; [ noto-fonts-emoji ];
+  }
+#+END_EXAMPLE
diff --git a/doc/builders/packages/ibus.xml b/doc/builders/packages/ibus.xml
deleted file mode 100644
index 2ed37903a273..000000000000
--- a/doc/builders/packages/ibus.xml
+++ /dev/null
@@ -1,57 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-ibus-typing-booster">
- <title>ibus-engines.typing-booster</title>
-
- <para>
-  This package is an ibus-based completion method to speed up typing.
- </para>
-
- <section xml:id="sec-ibus-typing-booster-activate">
-  <title>Activating the engine</title>
-
-  <para>
-   IBus needs to be configured accordingly to activate <literal>typing-booster</literal>. The configuration depends on the desktop manager in use. For detailed instructions, please refer to the <link xlink:href="https://mike-fabian.github.io/ibus-typing-booster/documentation.html">upstream docs</link>.
-  </para>
-
-  <para>
-   On NixOS you need to explicitly enable <literal>ibus</literal> with given engines before customizing your desktop to use <literal>typing-booster</literal>. This can be achieved using the <literal>ibus</literal> module:
-<programlisting>{ pkgs, ... }: {
-  i18n.inputMethod = {
-    enabled = "ibus";
-    ibus.engines = with pkgs.ibus-engines; [ typing-booster ];
-  };
-}</programlisting>
-  </para>
- </section>
-
- <section xml:id="sec-ibus-typing-booster-customize-hunspell">
-  <title>Using custom hunspell dictionaries</title>
-
-  <para>
-   The IBus engine is based on <literal>hunspell</literal> to support completion in many languages. By default the dictionaries <literal>de-de</literal>, <literal>en-us</literal>, <literal>fr-moderne</literal> <literal>es-es</literal>, <literal>it-it</literal>, <literal>sv-se</literal> and <literal>sv-fi</literal> are in use. To add another dictionary, the package can be overridden like this:
-<programlisting>ibus-engines.typing-booster.override {
-  langs = [ "de-at" "en-gb" ];
-}</programlisting>
-  </para>
-
-  <para>
-   <emphasis>Note: each language passed to <literal>langs</literal> must be an attribute name in <literal>pkgs.hunspellDicts</literal>.</emphasis>
-  </para>
- </section>
-
- <section xml:id="sec-ibus-typing-booster-emoji-picker">
-  <title>Built-in emoji picker</title>
-
-  <para>
-   The <literal>ibus-engines.typing-booster</literal> package contains a program named <literal>emoji-picker</literal>. To display all emojis correctly, a special font such as <literal>noto-fonts-emoji</literal> is needed:
-  </para>
-
-  <para>
-   On NixOS it can be installed using the following expression:
-<programlisting>{ pkgs, ... }: {
-  fonts.fonts = with pkgs; [ noto-fonts-emoji ];
-}</programlisting>
-  </para>
- </section>
-</section>
