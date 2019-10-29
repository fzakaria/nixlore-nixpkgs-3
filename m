From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:00 +0000
Message-ID: <72244.patch.d4b51feaf2f0@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/d4b51feaf2f0c4c23e337041be795f25cee35757
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/prefer-remote-fetch.org | 24 ++++++++++++++++++++++++
 doc/functions/prefer-remote-fetch.xml | 21 ---------------------
 2 files changed, 24 insertions(+), 21 deletions(-)
 create mode 100644 doc/functions/prefer-remote-fetch.org
 delete mode 100644 doc/functions/prefer-remote-fetch.xml

diff --git a/doc/functions/prefer-remote-fetch.org b/doc/functions/prefer-remote-fetch.org
new file mode 100644
index 000000000000..9b21e3de28e4
--- /dev/null
+++ b/doc/functions/prefer-remote-fetch.org
@@ -0,0 +1,24 @@
+* prefer-remote-fetch overlay
+  :PROPERTIES:
+  :CUSTOM_ID: sec-prefer-remote-fetch
+  :END:
+
+=prefer-remote-fetch= is an overlay that download sources on remote
+builder. This is useful when the evaluating machine has a slow upload
+while the builder can fetch faster directly from the source. To use it,
+put the following snippet as a new overlay:
+
+#+BEGIN_EXAMPLE
+  self: super:
+    (super.prefer-remote-fetch self super)
+#+END_EXAMPLE
+
+A full configuration example for that sets the overlay up for your own
+account, could look like this
+
+#+BEGIN_EXAMPLE
+  $ mkdir ~/.config/nixpkgs/overlays/
+  $ cat > ~/.config/nixpkgs/overlays/prefer-remote-fetch.nix <<EOF
+    self: super: super.prefer-remote-fetch self super
+  EOF
+#+END_EXAMPLE
diff --git a/doc/functions/prefer-remote-fetch.xml b/doc/functions/prefer-remote-fetch.xml
deleted file mode 100644
index 94d25d3d3aeb..000000000000
--- a/doc/functions/prefer-remote-fetch.xml
+++ /dev/null
@@ -1,21 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/xinclude"
-         xml:id="sec-prefer-remote-fetch">
- <title>prefer-remote-fetch overlay</title>
-
- <para>
-  <function>prefer-remote-fetch</function> is an overlay that download sources on remote builder. This is useful when the evaluating machine has a slow upload while the builder can fetch faster directly from the source. To use it, put the following snippet as a new overlay:
-<programlisting>
-self: super:
-  (super.prefer-remote-fetch self super)
-</programlisting>
-  A full configuration example for that sets the overlay up for your own account, could look like this
-<screen>
-<prompt>$ </prompt>mkdir ~/.config/nixpkgs/overlays/
-<prompt>$ </prompt>cat &gt; ~/.config/nixpkgs/overlays/prefer-remote-fetch.nix &lt;&lt;EOF
-  self: super: super.prefer-remote-fetch self super
-EOF
-</screen>
- </para>
-</section>
