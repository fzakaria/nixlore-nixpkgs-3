From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:24 +0000
Message-ID: <72244.patch.f39f35d6d5d7@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/f39f35d6d5d7a45b40f86fa0f61aa0c40c3b539e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/images/snaptools.org | 54 ++++++++++++++++++++++++++++
 doc/builders/images/snaptools.xml | 59 -------------------------------
 2 files changed, 54 insertions(+), 59 deletions(-)
 create mode 100644 doc/builders/images/snaptools.org
 delete mode 100644 doc/builders/images/snaptools.xml

diff --git a/doc/builders/images/snaptools.org b/doc/builders/images/snaptools.org
new file mode 100644
index 000000000000..376eb58fc31a
--- /dev/null
+++ b/doc/builders/images/snaptools.org
@@ -0,0 +1,54 @@
+* pkgs.snapTools
+  :PROPERTIES:
+  :CUSTOM_ID: sec-pkgs-snapTools
+  :END:
+
+=pkgs.snapTools= is a set of functions for creating Snapcraft images.
+Snap and Snapcraft is not used to perform these operations.
+
+** The makeSnap Function
+   :PROPERTIES:
+   :CUSTOM_ID: ssec-pkgs-snapTools-makeSnap-signature
+   :END:
+
+=makeSnap= takes a single named argument, =meta=. This argument mirrors
+[[https://docs.snapcraft.io/snap-format][the upstream =snap.yaml=
+format]] exactly.
+
+The =base= should not be be specified, as =makeSnap= will force set it.
+
+Currently, =makeSnap= does not support creating GUI stubs.
+
+** Build a Hello World Snap
+   :PROPERTIES:
+   :CUSTOM_ID: ssec-pkgs-snapTools-build-a-snap-hello
+   :END:
+
+The following expression packages GNU Hello as a Snapcraft snap.
+
+#+BEGIN_EXAMPLE
+#+END_EXAMPLE
+
+=nix-build= this expression and install it with
+=snap install ./result --dangerous=. =hello= will now be the Snapcraft
+version of the package.
+
+** Build a Hello World Snap
+   :PROPERTIES:
+   :CUSTOM_ID: ssec-pkgs-snapTools-build-a-snap-firefox
+   :END:
+
+Graphical programs require many more integrations with the host. This
+example uses Firefox as an example, because it is one of the most
+complicated programs we could package.
+
+#+BEGIN_EXAMPLE
+#+END_EXAMPLE
+
+=nix-build= this expression and install it with
+=snap install ./result --dangerous=. =nix-example-firefox= will now be
+the Snapcraft version of the Firefox package.
+
+The specific meaning behind plugs can be looked up in the
+[[https://docs.snapcraft.io/supported-interfaces][Snapcraft interface
+documentation]].
diff --git a/doc/builders/images/snaptools.xml b/doc/builders/images/snaptools.xml
deleted file mode 100644
index 422fcfa37d88..000000000000
--- a/doc/builders/images/snaptools.xml
+++ /dev/null
@@ -1,59 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="sec-pkgs-snapTools">
- <title>pkgs.snapTools</title>
-
- <para>
-  <varname>pkgs.snapTools</varname> is a set of functions for creating Snapcraft images. Snap and Snapcraft is not used to perform these operations.
- </para>
-
- <section xml:id="ssec-pkgs-snapTools-makeSnap-signature">
-  <title>The makeSnap Function</title>
-
-  <para>
-   <function>makeSnap</function> takes a single named argument, <parameter>meta</parameter>. This argument mirrors <link xlink:href="https://docs.snapcraft.io/snap-format">the upstream <filename>snap.yaml</filename> format</link> exactly.
-  </para>
-
-  <para>
-   The <parameter>base</parameter> should not be be specified, as <function>makeSnap</function> will force set it.
-  </para>
-
-  <para>
-   Currently, <function>makeSnap</function> does not support creating GUI stubs.
-  </para>
- </section>
-
- <section xml:id="ssec-pkgs-snapTools-build-a-snap-hello">
-  <title>Build a Hello World Snap</title>
-
-  <example xml:id="ex-snapTools-buildSnap-hello">
-   <title>Making a Hello World Snap</title>
-   <para>
-    The following expression packages GNU Hello as a Snapcraft snap.
-   </para>
-<programlisting><xi:include href="./snap/example-hello.nix" parse="text" /></programlisting>
-   <para>
-    <command>nix-build</command> this expression and install it with <command>snap install ./result --dangerous</command>. <command>hello</command> will now be the Snapcraft version of the package.
-   </para>
-  </example>
- </section>
-
- <section xml:id="ssec-pkgs-snapTools-build-a-snap-firefox">
-  <title>Build a Hello World Snap</title>
-
-  <example xml:id="ex-snapTools-buildSnap-firefox">
-   <title>Making a Graphical Snap</title>
-   <para>
-    Graphical programs require many more integrations with the host. This example uses Firefox as an example, because it is one of the most complicated programs we could package.
-   </para>
-<programlisting><xi:include href="./snap/example-firefox.nix" parse="text" /></programlisting>
-   <para>
-    <command>nix-build</command> this expression and install it with <command>snap install ./result --dangerous</command>. <command>nix-example-firefox</command> will now be the Snapcraft version of the Firefox package.
-   </para>
-   <para>
-    The specific meaning behind plugs can be looked up in the <link xlink:href="https://docs.snapcraft.io/supported-interfaces">Snapcraft interface documentation</link>.
-   </para>
-  </example>
- </section>
-</section>
