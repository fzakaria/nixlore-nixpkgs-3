From: "Michael Peyton Jones" <michaelpj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Nixpkgs documentation: expand nixpkgs configuration documentation
Date: Sun, 13 Aug 2017 16:14:47 +0000
Message-ID: <28240.patch.3cb19465938c@nixpkgs.nixlore.dev>
In-Reply-To: <28240@nixpkgs.nixlore.dev>
References: <28240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28240/commits/3cb19465938c1a639ff4642da0ac67762bf04a04
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular:
- Describe fully how the configuration is determined.
- Describe `NIXPKGS_CONFIG`.
---
 doc/configuration.xml | 56 ++++++++++++++++++++++++++-----------------
 1 file changed, 34 insertions(+), 22 deletions(-)

diff --git a/doc/configuration.xml b/doc/configuration.xml
index ac03b42714c6..d129d8456a36 100644
--- a/doc/configuration.xml
+++ b/doc/configuration.xml
@@ -33,28 +33,40 @@ that would be refused.
 <para>Each of these criteria can be altered in the nixpkgs
 configuration.</para>
 
-<para>The nixpkgs configuration for a NixOS system is set in the
-<literal>configuration.nix</literal>, as in the following example:
-<programlisting>
-{
-  nixpkgs.config = {
-    allowUnfree = true;
-  };
-}
-</programlisting>
-However, this does not allow unfree software for individual users.
-Their configurations are managed separately.</para>
-
-<para>A user's of nixpkgs configuration is stored in a user-specific
-configuration file located at
-<filename>~/.config/nixpkgs/config.nix</filename>. For example:
-<programlisting>
-{
-  allowUnfree = true;
-}
-</programlisting>
+<para>The nixpkgs configuration to use is determined as follows:
+
+<orderedlist>
+  <listitem>
+    <para>First, if a <varname>config</varname> argument is passed to the
+    nixpkgs function itself, then that is used. This can be passed explicitly
+    when importing nixpkgs, for example
+    <literal>import &lt;nixpkgs> { config = { allowUnfree = true; } }</literal>.</para> 
+
+    <para>On a NixOS system the value of the <literal>nixpkgs.config</literal> option, if present, 
+    is passed to the system Nixpkgs in this way. Note that this does not affect the config for
+    non-NixOS operations (e.g. <literal>nix-env</literal>), which are looked up independently.</para>
+  </listitem>
+
+  <listitem>
+    <para>Otherwise, if the environment variable <varname>NIXPKGS_CONFIG</varname> is set and the path
+    exists, then it is imported and used as the nixpkgs configuration.</para>
+
+    <para>On a NixOS system <varname>NIXPKGS_CONFIG</varname> is set to <filename>/etc/nix/nixpkgs-config.nix</filename>.
+    This can be used to set a global nixpkgs configuration for all users of that system.</para>
+  </listitem>
+
+  <listitem>
+    <para>Otherwise, if <filename>~/.config/nixpkgs/config.nix</filename> exists, then it is imported
+    and used as the nixpkgs configuration.</para>
+  </listitem>
+
+</orderedlist>
 </para>
 
+<para>This means that users should typically manage their nixpkgs config via <filename>~/.config/nixpkgs/config.nix</filename>,
+and NixOS system administrators should use <literal>nixpkgs.config</literal> and <filename>/etc/nix/nixpkgs-config.nix</filename>
+as appropriate.</para>
+
 <section xml:id="sec-allow-broken">
   <title>Installing broken packages</title>
 
@@ -226,8 +238,8 @@ configuration file located at
 packages via <literal>packageOverrides</literal></title>
 
 <para>You can define a function called
-<varname>packageOverrides</varname> in your local
-<filename>~/.config/nixpkgs/config.nix</filename> to override nix packages.  It
+<varname>packageOverrides</varname> in your nixpkgs config
+to override nix packages.  It
 must be a function that takes pkgs as an argument and return modified
 set of packages.
 
