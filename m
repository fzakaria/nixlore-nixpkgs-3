From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:40 +0000
Message-ID: <72244.patch.755cbc69c5db@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/755cbc69c5dbacc363dba28252f65258540cdc83
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/steam.org | 129 +++++++++++++++++++++++++++++++
 doc/builders/packages/steam.xml | 131 --------------------------------
 2 files changed, 129 insertions(+), 131 deletions(-)
 create mode 100644 doc/builders/packages/steam.org
 delete mode 100644 doc/builders/packages/steam.xml

diff --git a/doc/builders/packages/steam.org b/doc/builders/packages/steam.org
new file mode 100644
index 000000000000..743de8f2a3e8
--- /dev/null
+++ b/doc/builders/packages/steam.org
@@ -0,0 +1,129 @@
+* Steam
+  :PROPERTIES:
+  :CUSTOM_ID: sec-steam
+  :END:
+
+** Steam in Nix
+   :PROPERTIES:
+   :CUSTOM_ID: sec-steam-nix
+   :END:
+
+Steam is distributed as a =.deb= file, for now only as an i686 package
+(the amd64 package only has documentation). When unpacked, it has a
+script called =steam= that in Ubuntu (their target distro) would go to
+=/usr/bin =. When run for the first time, this script copies some files
+to the user's home, which include another script that is the ultimate
+responsible for launching the steam binary, which is also in $HOME.
+
+Nix problems and constraints:
+
+- We don't have =/bin/bash= and many scripts point there. Similarly for
+  =/usr/bin/python= .
+
+- We don't have the dynamic loader in =/lib =.
+
+- The =steam.sh= script in $HOME can not be patched, as it is checked
+  and rewritten by steam.
+
+- The steam binary cannot be patched, it's also checked.
+
+The current approach to deploy Steam in NixOS is composing a
+FHS-compatible chroot environment, as documented
+[[http://sandervanderburg.blogspot.nl/2013/09/composing-fhs-compatible-chroot.html][here]].
+This allows us to have binaries in the expected paths without disrupting
+the system, and to avoid patching them to work in a non FHS environment.
+
+** How to play
+   :PROPERTIES:
+   :CUSTOM_ID: sec-steam-play
+   :END:
+
+For 64-bit systems it's important to have
+
+#+BEGIN_EXAMPLE
+  hardware.opengl.driSupport32Bit = true;
+#+END_EXAMPLE
+
+in your =/etc/nixos/configuration.nix=. You'll also need
+
+#+BEGIN_EXAMPLE
+  hardware.pulseaudio.support32Bit = true;
+#+END_EXAMPLE
+
+if you are using PulseAudio - this will enable 32bit ALSA apps
+integration. To use the Steam controller or other Steam supported
+controllers such as the DualShock 4 or Nintendo Switch Pro, you need to
+add
+
+#+BEGIN_EXAMPLE
+  hardware.steam-hardware.enable = true;
+#+END_EXAMPLE
+
+to your configuration.
+
+** Troubleshooting
+   :PROPERTIES:
+   :CUSTOM_ID: sec-steam-troub
+   :END:
+
+- Steam fails to start. What do I do? :: Try to run
+
+  #+BEGIN_EXAMPLE
+    strace steam
+  #+END_EXAMPLE
+
+  to see what is causing steam to fail.
+
+- Using the FOSS Radeon or nouveau (nvidia) drivers :: 
+
+  - The =newStdcpp= parameter was removed since NixOS 17.09 and should
+    not be needed anymore.
+
+  - Steam ships statically linked with a version of libcrypto that
+    conflics with the one dynamically loaded by radeonsi_dri.so. If you
+    get the error
+
+    #+BEGIN_EXAMPLE
+      steam.sh: line 713: 7842 Segmentation fault (core dumped)
+    #+END_EXAMPLE
+
+    have a look at [[https://github.com/NixOS/nixpkgs/pull/20269][this
+    pull request]].
+
+- Java :: 
+
+  1. There is no java in steam chrootenv by default. If you get a
+     message like
+
+     #+BEGIN_EXAMPLE
+       /home/foo/.local/share/Steam/SteamApps/common/towns/towns.sh: line 1: java: command not found
+     #+END_EXAMPLE
+
+     You need to add
+
+     #+BEGIN_EXAMPLE
+        steam.override { withJava = true; };
+     #+END_EXAMPLE
+
+     to your configuration.
+
+** steam-run
+   :PROPERTIES:
+   :CUSTOM_ID: sec-steam-run
+   :END:
+
+The FHS-compatible chroot used for steam can also be used to run other
+linux games that expect a FHS environment. To do it, add
+
+#+BEGIN_EXAMPLE
+  pkgs.(steam.override {
+            nativeOnly = true;
+            newStdcpp = true;
+          }).run
+#+END_EXAMPLE
+
+to your configuration, rebuild, and run the game with
+
+#+BEGIN_EXAMPLE
+  steam-run ./foo
+#+END_EXAMPLE
diff --git a/doc/builders/packages/steam.xml b/doc/builders/packages/steam.xml
deleted file mode 100644
index 8dfede59ac1b..000000000000
--- a/doc/builders/packages/steam.xml
+++ /dev/null
@@ -1,131 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-steam">
- <title>Steam</title>
-
- <section xml:id="sec-steam-nix">
-  <title>Steam in Nix</title>
-
-  <para>
-   Steam is distributed as a <filename>.deb</filename> file, for now only as an i686 package (the amd64 package only has documentation). When unpacked, it has a script called <filename>steam</filename> that in Ubuntu (their target distro) would go to <filename>/usr/bin </filename>. When run for the first time, this script copies some files to the user's home, which include another script that is the ultimate responsible for launching the steam binary, which is also in $HOME.
-  </para>
-
-  <para>
-   Nix problems and constraints:
-   <itemizedlist>
-    <listitem>
-     <para>
-      We don't have <filename>/bin/bash</filename> and many scripts point there. Similarly for <filename>/usr/bin/python</filename> .
-     </para>
-    </listitem>
-    <listitem>
-     <para>
-      We don't have the dynamic loader in <filename>/lib </filename>.
-     </para>
-    </listitem>
-    <listitem>
-     <para>
-      The <filename>steam.sh</filename> script in $HOME can not be patched, as it is checked and rewritten by steam.
-     </para>
-    </listitem>
-    <listitem>
-     <para>
-      The steam binary cannot be patched, it's also checked.
-     </para>
-    </listitem>
-   </itemizedlist>
-  </para>
-
-  <para>
-   The current approach to deploy Steam in NixOS is composing a FHS-compatible chroot environment, as documented <link xlink:href="http://sandervanderburg.blogspot.nl/2013/09/composing-fhs-compatible-chroot.html">here</link>. This allows us to have binaries in the expected paths without disrupting the system, and to avoid patching them to work in a non FHS environment.
-  </para>
- </section>
-
- <section xml:id="sec-steam-play">
-  <title>How to play</title>
-
-  <para>
-   For 64-bit systems it's important to have
-<programlisting>hardware.opengl.driSupport32Bit = true;</programlisting>
-   in your <filename>/etc/nixos/configuration.nix</filename>. You'll also need
-<programlisting>hardware.pulseaudio.support32Bit = true;</programlisting>
-   if you are using PulseAudio - this will enable 32bit ALSA apps integration. To use the Steam controller or other Steam supported controllers such as the DualShock 4 or Nintendo Switch Pro, you need to add
-<programlisting>hardware.steam-hardware.enable = true;</programlisting>
-   to your configuration.
-  </para>
- </section>
-
- <section xml:id="sec-steam-troub">
-  <title>Troubleshooting</title>
-
-  <para>
-   <variablelist>
-    <varlistentry>
-     <term>
-      Steam fails to start. What do I do?
-     </term>
-     <listitem>
-      <para>
-       Try to run
-<programlisting>strace steam</programlisting>
-       to see what is causing steam to fail.
-      </para>
-     </listitem>
-    </varlistentry>
-    <varlistentry>
-     <term>
-      Using the FOSS Radeon or nouveau (nvidia) drivers
-     </term>
-     <listitem>
-      <itemizedlist>
-       <listitem>
-        <para>
-         The <literal>newStdcpp</literal> parameter was removed since NixOS 17.09 and should not be needed anymore.
-        </para>
-       </listitem>
-       <listitem>
-        <para>
-         Steam ships statically linked with a version of libcrypto that conflics with the one dynamically loaded by radeonsi_dri.so. If you get the error
-<programlisting>steam.sh: line 713: 7842 Segmentation fault (core dumped)</programlisting>
-         have a look at <link xlink:href="https://github.com/NixOS/nixpkgs/pull/20269">this pull request</link>.
-        </para>
-       </listitem>
-      </itemizedlist>
-     </listitem>
-    </varlistentry>
-    <varlistentry>
-     <term>
-      Java
-     </term>
-     <listitem>
-      <orderedlist>
-       <listitem>
-        <para>
-         There is no java in steam chrootenv by default. If you get a message like
-<programlisting>/home/foo/.local/share/Steam/SteamApps/common/towns/towns.sh: line 1: java: command not found</programlisting>
-         You need to add
-<programlisting> steam.override { withJava = true; };</programlisting>
-         to your configuration.
-        </para>
-       </listitem>
-      </orderedlist>
-     </listitem>
-    </varlistentry>
-   </variablelist>
-  </para>
- </section>
-
- <section xml:id="sec-steam-run">
-  <title>steam-run</title>
-
-  <para>
-   The FHS-compatible chroot used for steam can also be used to run other linux games that expect a FHS environment. To do it, add
-<programlisting>pkgs.(steam.override {
-          nativeOnly = true;
-          newStdcpp = true;
-        }).run</programlisting>
-   to your configuration, rebuild, and run the game with
-<programlisting>steam-run ./foo</programlisting>
-  </para>
- </section>
-</section>
