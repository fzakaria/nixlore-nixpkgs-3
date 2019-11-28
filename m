From: "Immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Add some documentation for texlive
Date: Thu, 28 Nov 2019 18:24:53 +0000
Message-ID: <74519.patch.f44e59c16434@nixpkgs.nixlore.dev>
In-Reply-To: <74519@nixpkgs.nixlore.dev>
References: <74519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74519/commits/f44e59c16434a05d1bf163201ae4f6313e204be6
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seem to be no good way of adding a custom package to texlive.combine, this change proposes a hackish way of doing it
---
 doc/languages-frameworks/texlive.xml | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/doc/languages-frameworks/texlive.xml b/doc/languages-frameworks/texlive.xml
index 7876cc213b66..57a535967e52 100644
--- a/doc/languages-frameworks/texlive.xml
+++ b/doc/languages-frameworks/texlive.xml
@@ -59,6 +59,27 @@ nix-repl> texlive.collection-<TAB>
   </itemizedlist>
  </section>
 
+ <section xml:id="sec-language-texlive-custom-packages">
+  <title>Custom packages</title>
+  <para>
+    You may find that you need to add your own package to the combination. This is currently not handled in a user-friendly way by the combine function. Here is a hackish way to do it, as an example:
+<programlisting>
+let
+  customDerivation = runCommand "customDerivation" {
+    passthru = { tlType = "run"; pname = "customDerivation"; };
+  } ''
+  # build your derivation here, its output should have folder structure
+  # similar to what would be expected in /usr/share/texmf in a regular OS.
+  '';
+in
+  texlive.combine {
+    # inherit (texlive) whatever-you-want;
+    customPackage = { pkgs = [ customDerivation ]; };
+  }
+</programlisting>
+  </para>
+ </section>
+
  <section xml:id="sec-language-texlive-known-problems">
   <title>Known problems</title>
 
