From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:19 +0000
Message-ID: <72244.patch.b920a3e345d4@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/b920a3e345d41c91c6121d693ab365bd670da894
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/platform-notes.org | 88 +++++++++++++++++++++++++++++++++++
 doc/stdenv/platform-notes.xml | 83 ---------------------------------
 2 files changed, 88 insertions(+), 83 deletions(-)
 create mode 100644 doc/stdenv/platform-notes.org
 delete mode 100644 doc/stdenv/platform-notes.xml

diff --git a/doc/stdenv/platform-notes.org b/doc/stdenv/platform-notes.org
new file mode 100644
index 000000000000..baa14a5b1390
--- /dev/null
+++ b/doc/stdenv/platform-notes.org
@@ -0,0 +1,88 @@
+* Platform Notes
+  :PROPERTIES:
+  :CUSTOM_ID: chap-platform-notes
+  :END:
+
+* Darwin (macOS)
+  :PROPERTIES:
+  :CUSTOM_ID: sec-darwin
+  :END:
+
+Some common issues when packaging software for Darwin:
+
+- The Darwin =stdenv= uses clang instead of gcc. When referring to the
+  compiler =$CC= or =cc= will work in both cases. Some builds hardcode
+  gcc/g++ in their build scripts, that can usually be fixed with using
+  something like =makeFlags = [ "CC=cc" ];= or by patching the build
+  scripts.
+
+  #+BEGIN_EXAMPLE
+    stdenv.mkDerivation {
+      name = "libfoo-1.2.3";
+      # ...
+      buildPhase = ''
+        $CC -o hello hello.c
+      '';
+    }
+  #+END_EXAMPLE
+
+- On Darwin, libraries are linked using absolute paths, libraries are
+  resolved by their =install_name= at link time. Sometimes packages
+  won't set this correctly causing the library lookups to fail at
+  runtime. This can be fixed by adding extra linker flags or by running
+  =install_name_tool -id= during the =fixupPhase=.
+
+  #+BEGIN_EXAMPLE
+    stdenv.mkDerivation {
+      name = "libfoo-1.2.3";
+      # ...
+      makeFlags = stdenv.lib.optional stdenv.isDarwin "LDFLAGS=-Wl,-install_name,$(out)/lib/libfoo.dylib";
+    }
+  #+END_EXAMPLE
+
+- Even if the libraries are linked using absolute paths and resolved via
+  their =install_name= correctly, tests can sometimes fail to run
+  binaries. This happens because the =checkPhase= runs before the
+  libraries are installed.
+
+  This can usually be solved by running the tests after the
+  =installPhase= or alternatively by using =DYLD_LIBRARY_PATH=. More
+  information about this variable can be found in the dyld 1 manpage.
+
+  #+BEGIN_EXAMPLE
+    dyld: Library not loaded: /nix/store/7hnmbscpayxzxrixrgxvvlifzlxdsdir-jq-1.5-lib/lib/libjq.1.dylib
+    Referenced from: /private/tmp/nix-build-jq-1.5.drv-0/jq-1.5/tests/../jq
+    Reason: image not found
+    ./tests/jqtest: line 5: 75779 Abort trap: 6
+  #+END_EXAMPLE
+
+  #+BEGIN_EXAMPLE
+    stdenv.mkDerivation {
+      name = "libfoo-1.2.3";
+      # ...
+      doInstallCheck = true;
+      installCheckTarget = "check";
+    }
+  #+END_EXAMPLE
+
+- Some packages assume xcode is available and use =xcrun= to resolve
+  build tools like =clang=, etc. This causes errors like
+  =xcode-select: error: no developer tools were found at '/Applications/Xcode.app'=
+  while the build doesn't actually depend on xcode.
+
+  #+BEGIN_EXAMPLE
+    stdenv.mkDerivation {
+      name = "libfoo-1.2.3";
+      # ...
+      prePatch = ''
+        substituteInPlace Makefile \
+            --replace '/usr/bin/xcrun clang' clang
+      '';
+    }
+  #+END_EXAMPLE
+
+  The package =xcbuild= can be used to build projects that really depend
+  on Xcode. However, this replacement is not 100% compatible with Xcode
+  and can occasionally cause issues.
+
+
diff --git a/doc/stdenv/platform-notes.xml b/doc/stdenv/platform-notes.xml
deleted file mode 100644
index 5a266fdc0eea..000000000000
--- a/doc/stdenv/platform-notes.xml
+++ /dev/null
@@ -1,83 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="chap-platform-notes">
- <title>Platform Notes</title>
- <section xml:id="sec-darwin">
-  <title>Darwin (macOS)</title>
-
-  <para>
-   Some common issues when packaging software for Darwin:
-  </para>
-
-  <itemizedlist>
-   <listitem>
-    <para>
-     The Darwin <literal>stdenv</literal> uses clang instead of gcc. When referring to the compiler <varname>$CC</varname> or <command>cc</command> will work in both cases. Some builds hardcode gcc/g++ in their build scripts, that can usually be fixed with using something like <literal>makeFlags = [ "CC=cc" ];</literal> or by patching the build scripts.
-    </para>
-<programlisting>
-stdenv.mkDerivation {
-  name = "libfoo-1.2.3";
-  # ...
-  buildPhase = ''
-    $CC -o hello hello.c
-  '';
-}
-</programlisting>
-   </listitem>
-   <listitem>
-    <para>
-     On Darwin, libraries are linked using absolute paths, libraries are resolved by their <literal>install_name</literal> at link time. Sometimes packages won't set this correctly causing the library lookups to fail at runtime. This can be fixed by adding extra linker flags or by running <command>install_name_tool -id</command> during the <function>fixupPhase</function>.
-    </para>
-<programlisting>
-stdenv.mkDerivation {
-  name = "libfoo-1.2.3";
-  # ...
-  makeFlags = stdenv.lib.optional stdenv.isDarwin "LDFLAGS=-Wl,-install_name,$(out)/lib/libfoo.dylib";
-}
-</programlisting>
-   </listitem>
-   <listitem>
-    <para>
-     Even if the libraries are linked using absolute paths and resolved via their <literal>install_name</literal> correctly, tests can sometimes fail to run binaries. This happens because the <varname>checkPhase</varname> runs before the libraries are installed.
-    </para>
-    <para>
-     This can usually be solved by running the tests after the <varname>installPhase</varname> or alternatively by using <varname>DYLD_LIBRARY_PATH</varname>. More information about this variable can be found in the <citerefentry>
-     <refentrytitle>dyld</refentrytitle>
-     <manvolnum>1</manvolnum></citerefentry> manpage.
-    </para>
-<programlisting>
-dyld: Library not loaded: /nix/store/7hnmbscpayxzxrixrgxvvlifzlxdsdir-jq-1.5-lib/lib/libjq.1.dylib
-Referenced from: /private/tmp/nix-build-jq-1.5.drv-0/jq-1.5/tests/../jq
-Reason: image not found
-./tests/jqtest: line 5: 75779 Abort trap: 6
-</programlisting>
-<programlisting>
-stdenv.mkDerivation {
-  name = "libfoo-1.2.3";
-  # ...
-  doInstallCheck = true;
-  installCheckTarget = "check";
-}
-</programlisting>
-   </listitem>
-   <listitem>
-    <para>
-     Some packages assume xcode is available and use <command>xcrun</command> to resolve build tools like <command>clang</command>, etc. This causes errors like <code>xcode-select: error: no developer tools were found at '/Applications/Xcode.app'</code> while the build doesn't actually depend on xcode.
-    </para>
-<programlisting>
-stdenv.mkDerivation {
-  name = "libfoo-1.2.3";
-  # ...
-  prePatch = ''
-    substituteInPlace Makefile \
-        --replace '/usr/bin/xcrun clang' clang
-  '';
-}
-</programlisting>
-    <para>
-     The package <literal>xcbuild</literal> can be used to build projects that really depend on Xcode. However, this replacement is not 100% compatible with Xcode and can occasionally cause issues.
-    </para>
-   </listitem>
-  </itemizedlist>
- </section>
-</chapter>
