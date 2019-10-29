From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:24 +0000
Message-ID: <72244.patch.1c2d81771e63@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/1c2d81771e6375015d7bcd929baa7a7340e27793
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/administration/boot-problems.org   | 40 +++++++++
 .../manual/administration/boot-problems.xml   | 90 -------------------
 2 files changed, 40 insertions(+), 90 deletions(-)
 create mode 100644 nixos/doc/manual/administration/boot-problems.org
 delete mode 100644 nixos/doc/manual/administration/boot-problems.xml

diff --git a/nixos/doc/manual/administration/boot-problems.org b/nixos/doc/manual/administration/boot-problems.org
new file mode 100644
index 000000000000..8f97d217b822
--- /dev/null
+++ b/nixos/doc/manual/administration/boot-problems.org
@@ -0,0 +1,40 @@
+* Boot Problems
+  :PROPERTIES:
+  :CUSTOM_ID: sec-boot-problems
+  :END:
+
+If NixOS fails to boot, there are a number of kernel command line
+parameters that may help you to identify or fix the issue. You can add
+these parameters in the GRUB boot menu by pressing “e” to modify the
+selected boot entry and editing the line starting with =linux=. The
+following are some useful kernel command line parameters that are
+recognised by the NixOS boot scripts or by systemd:
+
+- =boot.shell_on_fail= :: Start a root shell if something goes wrong in
+  stage 1 of the boot process (the initial ramdisk). This is disabled by
+  default because there is no authentication for the root shell.
+
+- =boot.debug1= :: Start an interactive shell in stage 1 before anything
+  useful has been done. That is, no modules have been loaded and no file
+  systems have been mounted, except for =/proc= and =/sys=.
+
+- =boot.trace= :: Print every shell command executed by the stage 1 and
+  2 boot scripts.
+
+- =single= :: Boot into rescue mode (a.k.a. single user mode). This will
+  cause systemd to start nothing but the unit =rescue.target=, which
+  runs =sulogin= to prompt for the root password and start a root login
+  shell. Exiting the shell causes the system to continue with the normal
+  boot process.
+
+- =systemd.log_level=debug systemd.log_target=console= :: Make systemd
+  very verbose and send log messages to the console instead of the
+  journal.
+
+For more parameters recognised by systemd, see systemd 1.
+
+If no login prompts or X11 login screens appear (e.g. due to hanging
+dependencies), you can press Alt+ArrowUp. If you're lucky, this will
+start rescue mode (described above). (Also note that since most units
+have a 90-second timeout before systemd gives up on them, the =agetty=
+login prompts should appear eventually unless something is very wrong.)
diff --git a/nixos/doc/manual/administration/boot-problems.xml b/nixos/doc/manual/administration/boot-problems.xml
deleted file mode 100644
index de3d8ac21aeb..000000000000
--- a/nixos/doc/manual/administration/boot-problems.xml
+++ /dev/null
@@ -1,90 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-        xmlns:xlink="http://www.w3.org/1999/xlink"
-        xmlns:xi="http://www.w3.org/2001/XInclude"
-        version="5.0"
-        xml:id="sec-boot-problems">
- <title>Boot Problems</title>
-
- <para>
-  If NixOS fails to boot, there are a number of kernel command line parameters
-  that may help you to identify or fix the issue. You can add these parameters
-  in the GRUB boot menu by pressing “e” to modify the selected boot entry
-  and editing the line starting with <literal>linux</literal>. The following
-  are some useful kernel command line parameters that are recognised by the
-  NixOS boot scripts or by systemd:
-  <variablelist>
-   <varlistentry>
-    <term>
-     <literal>boot.shell_on_fail</literal>
-    </term>
-    <listitem>
-     <para>
-      Start a root shell if something goes wrong in stage 1 of the boot process
-      (the initial ramdisk). This is disabled by default because there is no
-      authentication for the root shell.
-     </para>
-    </listitem>
-   </varlistentry>
-   <varlistentry>
-    <term>
-     <literal>boot.debug1</literal>
-    </term>
-    <listitem>
-     <para>
-      Start an interactive shell in stage 1 before anything useful has been
-      done. That is, no modules have been loaded and no file systems have been
-      mounted, except for <filename>/proc</filename> and
-      <filename>/sys</filename>.
-     </para>
-    </listitem>
-   </varlistentry>
-   <varlistentry>
-    <term>
-     <literal>boot.trace</literal>
-    </term>
-    <listitem>
-     <para>
-      Print every shell command executed by the stage 1 and 2 boot scripts.
-     </para>
-    </listitem>
-   </varlistentry>
-   <varlistentry>
-    <term>
-     <literal>single</literal>
-    </term>
-    <listitem>
-     <para>
-      Boot into rescue mode (a.k.a. single user mode). This will cause systemd
-      to start nothing but the unit <literal>rescue.target</literal>, which
-      runs <command>sulogin</command> to prompt for the root password and start
-      a root login shell. Exiting the shell causes the system to continue with
-      the normal boot process.
-     </para>
-    </listitem>
-   </varlistentry>
-   <varlistentry>
-    <term>
-     <literal>systemd.log_level=debug systemd.log_target=console</literal>
-    </term>
-    <listitem>
-     <para>
-      Make systemd very verbose and send log messages to the console instead of
-      the journal.
-     </para>
-    </listitem>
-   </varlistentry>
-  </variablelist>
-  For more parameters recognised by systemd, see <citerefentry>
-  <refentrytitle>systemd</refentrytitle>
-  <manvolnum>1</manvolnum></citerefentry>.
- </para>
-
- <para>
-  If no login prompts or X11 login screens appear (e.g. due to hanging
-  dependencies), you can press Alt+ArrowUp. If you’re lucky, this will start
-  rescue mode (described above). (Also note that since most units have a
-  90-second timeout before systemd gives up on them, the
-  <command>agetty</command> login prompts should appear eventually unless
-  something is very wrong.)
- </para>
-</section>
