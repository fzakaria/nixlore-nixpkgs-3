From: "Mikey Ariel" <mariel@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Fixing file name conventions and adding a missed section file
Date: Sun, 24 Aug 2014 17:20:10 +0000
Message-ID: <3767.patch.670928c990b1@nixpkgs.nixlore.dev>
In-Reply-To: <3767@nixpkgs.nixlore.dev>
References: <3767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3767/commits/670928c990b1e1cfaf6da6b5219a56043c4ac336
X-GitHub-Login: thatdocslady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration/LUKS-file-systems.xml       |  43 ++++
 .../configuration/ad-hoc-network-config.xml   |  24 ++
 .../manual/configuration/ad-hoc-packages.xml  |  63 +++++
 .../configuration/ad_hoc_network_config.xml   |  24 --
 .../manual/configuration/ad_hoc_packages.xml  |  63 -----
 .../configuration/adding-custom-packages.xml  |  84 +++++++
 .../configuration/adding_custom_packages.xml  |  84 -------
 .../doc/manual/configuration/config-file.xml  | 215 ++++++++++++++++++
 .../manual/configuration/config-syntax.xml    |  27 +++
 .../doc/manual/configuration/config_file.xml  | 215 ------------------
 .../manual/configuration/config_syntax.xml    |  27 ---
 .../manual/configuration/configuration.xml    |  12 +-
 .../configuration/customizing-packages.xml    |  92 ++++++++
 .../configuration/customizing_packages.xml    |  92 --------
 .../configuration/declarative-packages.xml    |  43 ++++
 .../configuration/declarative_packages.xml    |  43 ----
 .../doc/manual/configuration/file-systems.xml |  40 ++++
 .../doc/manual/configuration/file_systems.xml |  75 ------
 .../doc/manual/configuration/ipv4-config.xml  |  47 ++++
 .../doc/manual/configuration/ipv4_config.xml  |  47 ----
 .../doc/manual/configuration/ipv6-config.xml  |  20 ++
 .../doc/manual/configuration/ipv6_config.xml  |  20 --
 .../doc/manual/configuration/linux-kernel.xml |  69 ++++++
 .../doc/manual/configuration/linux_kernel.xml |  69 ------
 .../manual/configuration/network-manager.xml  |  27 +++
 .../manual/configuration/network_manager.xml  |  27 ---
 nixos/doc/manual/configuration/networking.xml |  10 +-
 .../doc/manual/configuration/package-mgmt.xml |  36 +++
 .../doc/manual/configuration/package_mgmt.xml |  36 ---
 nixos/doc/manual/configuration/user-mgmt.xml  |  95 ++++++++
 nixos/doc/manual/configuration/user_mgmt.xml  |  95 --------
 nixos/doc/manual/configuration/x-windows.xml  |  94 ++++++++
 nixos/doc/manual/configuration/x_windows.xml  |  94 --------
 .../manual/installation/changing-config.xml   |  90 ++++++++
 .../manual/installation/changing_config.xml   |  90 --------
 .../doc/manual/installation/installation.xml  |   2 +-
 .../manual/installation/installing-UEFI.xml   |  51 +++++
 .../manual/installation/installing-USB.xml    |  29 +++
 nixos/doc/manual/installation/installing.xml  |   4 +-
 .../manual/installation/installing_UEFI.xml   |  51 -----
 .../manual/installation/installing_USB.xml    |  29 ---
 41 files changed, 1203 insertions(+), 1195 deletions(-)
 create mode 100644 nixos/doc/manual/configuration/LUKS-file-systems.xml
 create mode 100644 nixos/doc/manual/configuration/ad-hoc-network-config.xml
 create mode 100644 nixos/doc/manual/configuration/ad-hoc-packages.xml
 delete mode 100644 nixos/doc/manual/configuration/ad_hoc_network_config.xml
 delete mode 100644 nixos/doc/manual/configuration/ad_hoc_packages.xml
 create mode 100644 nixos/doc/manual/configuration/adding-custom-packages.xml
 delete mode 100644 nixos/doc/manual/configuration/adding_custom_packages.xml
 create mode 100644 nixos/doc/manual/configuration/config-file.xml
 create mode 100644 nixos/doc/manual/configuration/config-syntax.xml
 delete mode 100644 nixos/doc/manual/configuration/config_file.xml
 delete mode 100644 nixos/doc/manual/configuration/config_syntax.xml
 create mode 100644 nixos/doc/manual/configuration/customizing-packages.xml
 delete mode 100644 nixos/doc/manual/configuration/customizing_packages.xml
 create mode 100644 nixos/doc/manual/configuration/declarative-packages.xml
 delete mode 100644 nixos/doc/manual/configuration/declarative_packages.xml
 create mode 100644 nixos/doc/manual/configuration/file-systems.xml
 delete mode 100644 nixos/doc/manual/configuration/file_systems.xml
 create mode 100644 nixos/doc/manual/configuration/ipv4-config.xml
 delete mode 100644 nixos/doc/manual/configuration/ipv4_config.xml
 create mode 100644 nixos/doc/manual/configuration/ipv6-config.xml
 delete mode 100644 nixos/doc/manual/configuration/ipv6_config.xml
 create mode 100644 nixos/doc/manual/configuration/linux-kernel.xml
 delete mode 100644 nixos/doc/manual/configuration/linux_kernel.xml
 create mode 100644 nixos/doc/manual/configuration/network-manager.xml
 delete mode 100644 nixos/doc/manual/configuration/network_manager.xml
 create mode 100644 nixos/doc/manual/configuration/package-mgmt.xml
 delete mode 100644 nixos/doc/manual/configuration/package_mgmt.xml
 create mode 100644 nixos/doc/manual/configuration/user-mgmt.xml
 delete mode 100644 nixos/doc/manual/configuration/user_mgmt.xml
 create mode 100644 nixos/doc/manual/configuration/x-windows.xml
 delete mode 100644 nixos/doc/manual/configuration/x_windows.xml
 create mode 100644 nixos/doc/manual/installation/changing-config.xml
 delete mode 100644 nixos/doc/manual/installation/changing_config.xml
 create mode 100644 nixos/doc/manual/installation/installing-UEFI.xml
 create mode 100644 nixos/doc/manual/installation/installing-USB.xml
 delete mode 100644 nixos/doc/manual/installation/installing_UEFI.xml
 delete mode 100644 nixos/doc/manual/installation/installing_USB.xml

diff --git a/nixos/doc/manual/configuration/LUKS-file-systems.xml b/nixos/doc/manual/configuration/LUKS-file-systems.xml
new file mode 100644
index 000000000000..c6355b649a2a
--- /dev/null
+++ b/nixos/doc/manual/configuration/LUKS-file-systems.xml
@@ -0,0 +1,43 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-luks-file-systems">
+    
+    
+    <title>LUKS-encrypted file systems</title>
+    
+    <para>NixOS supports file systems that are encrypted using
+        <emphasis>LUKS</emphasis> (Linux Unified Key Setup).  For example,
+        here is how you create an encrypted Ext4 file system on the device
+        <filename>/dev/sda2</filename>:
+        
+        <screen>
+$ cryptsetup luksFormat /dev/sda2
+
+WARNING!
+========
+This will overwrite data on /dev/sda2 irrevocably.
+
+Are you sure? (Type uppercase yes): YES
+Enter LUKS passphrase: ***
+Verify passphrase: ***
+
+$ cryptsetup luksOpen /dev/sda2 crypted
+Enter passphrase for /dev/sda2: ***
+
+$ mkfs.ext4 /dev/mapper/crypted
+</screen>
+        
+        To ensure that this file system is automatically mounted at boot time
+        as <filename>/</filename>, add the following to
+        <filename>configuration.nix</filename>:
+        
+        <programlisting>
+boot.initrd.luks.devices = [ { device = "/dev/sda2"; name = "crypted"; } ];
+fileSystems."/".device = "/dev/mapper/crypted";
+</programlisting>
+        
+    </para>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ad-hoc-network-config.xml b/nixos/doc/manual/configuration/ad-hoc-network-config.xml
new file mode 100644
index 000000000000..12fb008b5c5b
--- /dev/null
+++ b/nixos/doc/manual/configuration/ad-hoc-network-config.xml
@@ -0,0 +1,24 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="ad-hoc-network-config">
+    
+    <title>Ad-Hoc Configuration</title>
+    
+    <para>You can use <option>networking.localCommands</option> to specify
+        shell commands to be run at the end of
+        <literal>network-setup.service</literal>.  This is useful for doing
+        network configuration not covered by the existing NixOS modules.  For
+        instance, to statically configure an IPv6 address:
+        
+        <programlisting>
+networking.localCommands =
+  ''
+    ip -6 addr add 2001:610:685:1::1/64 dev eth0
+  '';
+</programlisting>
+        
+    </para>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ad-hoc-packages.xml b/nixos/doc/manual/configuration/ad-hoc-packages.xml
new file mode 100644
index 000000000000..397a45438356
--- /dev/null
+++ b/nixos/doc/manual/configuration/ad-hoc-packages.xml
@@ -0,0 +1,63 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-ad-hoc-packages">
+    
+    <title>Ad-Hoc Package Management</title>
+    
+    <para>With the command <command>nix-env</command>, you can install and
+        uninstall packages from the command line.  For instance, to install
+        Mozilla Thunderbird:
+        
+        <screen>
+$ nix-env -iA nixos.pkgs.thunderbird</screen>
+        
+        If you invoke this as root, the package is installed in the Nix
+        profile <filename>/nix/var/nix/profiles/default</filename> and visible
+        to all users of the system; otherwise, the package ends up in
+        <filename>/nix/var/nix/profiles/per-user/<replaceable>username</replaceable>/profile</filename>
+        and is not visible to other users.  The <option>-A</option> flag
+        specifies the package by its attribute name; without it, the package
+        is installed by matching against its package name
+        (e.g. <literal>thunderbird</literal>).  The latter is slower because
+        it requires matching against all available Nix packages, and is
+        ambiguous if there are multiple matching packages.</para>
+    
+    <para>Packages come from the NixOS channel.  You typically upgrade a
+        package by updating to the latest version of the NixOS channel:
+        <screen>
+$ nix-channel --update nixos
+</screen>
+        and then running <literal>nix-env -i</literal> again.  Other packages
+        in the profile are <emphasis>not</emphasis> affected; this is the
+        crucial difference with the declarative style of package management,
+        where running <command>nixos-rebuild switch</command> causes all
+        packages to be updated to their current versions in the NixOS channel.
+        You can however upgrade all packages for which there is a newer
+        version by doing:
+        <screen>
+$ nix-env -u '*'
+</screen>
+    </para>
+    
+    <para>A package can be uninstalled using the <option>-e</option>
+        flag:
+        <screen>
+$ nix-env -e thunderbird
+</screen>
+    </para>
+    
+    <para>Finally, you can roll back an undesirable
+        <command>nix-env</command> action:
+        <screen>
+$ nix-env --rollback
+</screen>
+    </para>
+    
+    <para><command>nix-env</command> has many more flags.  For details,
+        see the
+        <citerefentry><refentrytitle>nix-env</refentrytitle><manvolnum>1</manvolnum></citerefentry>
+        manpage or the Nix manual.</para>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ad_hoc_network_config.xml b/nixos/doc/manual/configuration/ad_hoc_network_config.xml
deleted file mode 100644
index 12fb008b5c5b..000000000000
--- a/nixos/doc/manual/configuration/ad_hoc_network_config.xml
+++ /dev/null
@@ -1,24 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="ad-hoc-network-config">
-    
-    <title>Ad-Hoc Configuration</title>
-    
-    <para>You can use <option>networking.localCommands</option> to specify
-        shell commands to be run at the end of
-        <literal>network-setup.service</literal>.  This is useful for doing
-        network configuration not covered by the existing NixOS modules.  For
-        instance, to statically configure an IPv6 address:
-        
-        <programlisting>
-networking.localCommands =
-  ''
-    ip -6 addr add 2001:610:685:1::1/64 dev eth0
-  '';
-</programlisting>
-        
-    </para>
-    
-</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ad_hoc_packages.xml b/nixos/doc/manual/configuration/ad_hoc_packages.xml
deleted file mode 100644
index 397a45438356..000000000000
--- a/nixos/doc/manual/configuration/ad_hoc_packages.xml
+++ /dev/null
@@ -1,63 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-ad-hoc-packages">
-    
-    <title>Ad-Hoc Package Management</title>
-    
-    <para>With the command <command>nix-env</command>, you can install and
-        uninstall packages from the command line.  For instance, to install
-        Mozilla Thunderbird:
-        
-        <screen>
-$ nix-env -iA nixos.pkgs.thunderbird</screen>
-        
-        If you invoke this as root, the package is installed in the Nix
-        profile <filename>/nix/var/nix/profiles/default</filename> and visible
-        to all users of the system; otherwise, the package ends up in
-        <filename>/nix/var/nix/profiles/per-user/<replaceable>username</replaceable>/profile</filename>
-        and is not visible to other users.  The <option>-A</option> flag
-        specifies the package by its attribute name; without it, the package
-        is installed by matching against its package name
-        (e.g. <literal>thunderbird</literal>).  The latter is slower because
-        it requires matching against all available Nix packages, and is
-        ambiguous if there are multiple matching packages.</para>
-    
-    <para>Packages come from the NixOS channel.  You typically upgrade a
-        package by updating to the latest version of the NixOS channel:
-        <screen>
-$ nix-channel --update nixos
-</screen>
-        and then running <literal>nix-env -i</literal> again.  Other packages
-        in the profile are <emphasis>not</emphasis> affected; this is the
-        crucial difference with the declarative style of package management,
-        where running <command>nixos-rebuild switch</command> causes all
-        packages to be updated to their current versions in the NixOS channel.
-        You can however upgrade all packages for which there is a newer
-        version by doing:
-        <screen>
-$ nix-env -u '*'
-</screen>
-    </para>
-    
-    <para>A package can be uninstalled using the <option>-e</option>
-        flag:
-        <screen>
-$ nix-env -e thunderbird
-</screen>
-    </para>
-    
-    <para>Finally, you can roll back an undesirable
-        <command>nix-env</command> action:
-        <screen>
-$ nix-env --rollback
-</screen>
-    </para>
-    
-    <para><command>nix-env</command> has many more flags.  For details,
-        see the
-        <citerefentry><refentrytitle>nix-env</refentrytitle><manvolnum>1</manvolnum></citerefentry>
-        manpage or the Nix manual.</para>
-    
-</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/adding-custom-packages.xml b/nixos/doc/manual/configuration/adding-custom-packages.xml
new file mode 100644
index 000000000000..d7e45238c179
--- /dev/null
+++ b/nixos/doc/manual/configuration/adding-custom-packages.xml
@@ -0,0 +1,84 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-custom-packages">
+    
+    <title>Adding Custom Packages</title>
+    
+    <para>It’s possible that a package you need is not available in NixOS.
+        In that case, you can do two things.  First, you can clone the Nixpkgs
+        repository, add the package to your clone, and (optionally) submit a
+        patch or pull request to have it accepted into the main Nixpkgs
+        repository.  This is described in detail in the <link
+            xlink:href="http://nixos.org/nixpkgs/manual">Nixpkgs manual</link>.
+        In short, you clone Nixpkgs:
+        
+        <screen>
+$ git clone git://github.com/NixOS/nixpkgs.git
+$ cd nixpkgs
+</screen>
+        
+        Then you write and test the package as described in the Nixpkgs
+        manual.  Finally, you add it to
+        <literal>environment.systemPackages</literal>, e.g.
+        
+        <programlisting>
+environment.systemPackages = [ pkgs.my-package ];
+</programlisting>
+        
+        and you run <command>nixos-rebuild</command>, specifying your own
+        Nixpkgs tree:
+        
+        <screen>
+$ nixos-rebuild switch -I nixpkgs=/path/to/my/nixpkgs</screen>
+        
+    </para>
+    
+    <para>The second possibility is to add the package outside of the
+        Nixpkgs tree.  For instance, here is how you specify a build of the
+        <link xlink:href="http://www.gnu.org/software/hello/">GNU Hello</link>
+        package directly in <filename>configuration.nix</filename>:
+        
+        <programlisting>
+environment.systemPackages =
+  let
+    my-hello = with pkgs; stdenv.mkDerivation rec {
+      name = "hello-2.8";
+      src = fetchurl {
+        url = "mirror://gnu/hello/${name}.tar.gz";
+        sha256 = "0wqd8sjmxfskrflaxywc7gqw7sfawrfvdxd9skxawzfgyy0pzdz6";
+      };
+    };
+  in
+  [ my-hello ];
+</programlisting>
+        
+        Of course, you can also move the definition of
+        <literal>my-hello</literal> into a separate Nix expression, e.g.
+        <programlisting>
+environment.systemPackages = [ (import ./my-hello.nix) ];
+</programlisting>
+        where <filename>my-hello.nix</filename> contains:
+        <programlisting>
+with import &lt;nixpkgs> {}; # bring all of Nixpkgs into scope
+
+stdenv.mkDerivation rec {
+  name = "hello-2.8";
+  src = fetchurl {
+    url = "mirror://gnu/hello/${name}.tar.gz";
+    sha256 = "0wqd8sjmxfskrflaxywc7gqw7sfawrfvdxd9skxawzfgyy0pzdz6";
+  };
+}
+</programlisting>
+        
+        This allows testing the package easily:
+        <screen>
+$ nix-build my-hello.nix
+$ ./result/bin/hello
+Hello, world!
+</screen>
+        
+    </para>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/adding_custom_packages.xml b/nixos/doc/manual/configuration/adding_custom_packages.xml
deleted file mode 100644
index d7e45238c179..000000000000
--- a/nixos/doc/manual/configuration/adding_custom_packages.xml
+++ /dev/null
@@ -1,84 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-custom-packages">
-    
-    <title>Adding Custom Packages</title>
-    
-    <para>It’s possible that a package you need is not available in NixOS.
-        In that case, you can do two things.  First, you can clone the Nixpkgs
-        repository, add the package to your clone, and (optionally) submit a
-        patch or pull request to have it accepted into the main Nixpkgs
-        repository.  This is described in detail in the <link
-            xlink:href="http://nixos.org/nixpkgs/manual">Nixpkgs manual</link>.
-        In short, you clone Nixpkgs:
-        
-        <screen>
-$ git clone git://github.com/NixOS/nixpkgs.git
-$ cd nixpkgs
-</screen>
-        
-        Then you write and test the package as described in the Nixpkgs
-        manual.  Finally, you add it to
-        <literal>environment.systemPackages</literal>, e.g.
-        
-        <programlisting>
-environment.systemPackages = [ pkgs.my-package ];
-</programlisting>
-        
-        and you run <command>nixos-rebuild</command>, specifying your own
-        Nixpkgs tree:
-        
-        <screen>
-$ nixos-rebuild switch -I nixpkgs=/path/to/my/nixpkgs</screen>
-        
-    </para>
-    
-    <para>The second possibility is to add the package outside of the
-        Nixpkgs tree.  For instance, here is how you specify a build of the
-        <link xlink:href="http://www.gnu.org/software/hello/">GNU Hello</link>
-        package directly in <filename>configuration.nix</filename>:
-        
-        <programlisting>
-environment.systemPackages =
-  let
-    my-hello = with pkgs; stdenv.mkDerivation rec {
-      name = "hello-2.8";
-      src = fetchurl {
-        url = "mirror://gnu/hello/${name}.tar.gz";
-        sha256 = "0wqd8sjmxfskrflaxywc7gqw7sfawrfvdxd9skxawzfgyy0pzdz6";
-      };
-    };
-  in
-  [ my-hello ];
-</programlisting>
-        
-        Of course, you can also move the definition of
-        <literal>my-hello</literal> into a separate Nix expression, e.g.
-        <programlisting>
-environment.systemPackages = [ (import ./my-hello.nix) ];
-</programlisting>
-        where <filename>my-hello.nix</filename> contains:
-        <programlisting>
-with import &lt;nixpkgs> {}; # bring all of Nixpkgs into scope
-
-stdenv.mkDerivation rec {
-  name = "hello-2.8";
-  src = fetchurl {
-    url = "mirror://gnu/hello/${name}.tar.gz";
-    sha256 = "0wqd8sjmxfskrflaxywc7gqw7sfawrfvdxd9skxawzfgyy0pzdz6";
-  };
-}
-</programlisting>
-        
-        This allows testing the package easily:
-        <screen>
-$ nix-build my-hello.nix
-$ ./result/bin/hello
-Hello, world!
-</screen>
-        
-    </para>
-    
-</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/config-file.xml b/nixos/doc/manual/configuration/config-file.xml
new file mode 100644
index 000000000000..d9df79479922
--- /dev/null
+++ b/nixos/doc/manual/configuration/config-file.xml
@@ -0,0 +1,215 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-configuration-file">
+
+<info>
+    <title>NixOS Configuration File</title>
+</info>
+    
+    <para>The NixOS configuration file generally looks like this:
+    
+    <programlisting>
+{ config, pkgs, ... }:
+
+{ <replaceable>option definitions</replaceable>
+}
+</programlisting>
+    
+    The first line (<literal>{ config, pkgs, ... }:</literal>) denotes
+    that this is actually a function that takes at least the two arguments
+    <varname>config</varname> and <varname>pkgs</varname>.  (These are
+    explained later.)  The function returns a <emphasis>set</emphasis> of
+    option definitions (<literal>{ <replaceable>...</replaceable> }</literal>).  These definitions have the
+    form <literal><replaceable>name</replaceable> =
+        <replaceable>value</replaceable></literal>, where
+    <replaceable>name</replaceable> is the name of an option and
+    <replaceable>value</replaceable> is its value.  For example,
+    
+    <programlisting>
+{ config, pkgs, ... }:
+
+{ services.httpd.enable = true;
+  services.httpd.adminAddr = "alice@example.org";
+  services.httpd.documentRoot = "/webroot";
+}
+</programlisting>
+    
+    defines a configuration with three option definitions that together
+    enable the Apache HTTP Server with <filename>/webroot</filename> as
+    the document root.</para>
+
+<para>Sets can be nested, and in fact dots in option names are
+    shorthand for defining a set containing another set.  For instance,
+    <option>services.httpd.enable</option> defines a set named
+    <varname>services</varname> that contains a set named
+    <varname>httpd</varname>, which in turn contains an option definition
+    named <varname>enable</varname> with value <literal>true</literal>.
+    This means that the example above can also be written as:
+    
+    <programlisting>
+{ config, pkgs, ... }:
+
+{ services = {
+    httpd = {
+      enable = true;
+      adminAddr = "alice@example.org";
+      documentRoot = "/webroot";
+    };
+  };
+}
+</programlisting>
+    
+    which may be more convenient if you have lots of option definitions
+    that share the same prefix (such as
+    <literal>services.httpd</literal>).</para>
+
+<para>NixOS checks your option definitions for correctness.  For
+    instance, if you try to define an option that doesn’t exist (that is,
+    doesn’t have a corresponding <emphasis>option declaration</emphasis>),
+    <command>nixos-rebuild</command> will give an error like:
+    <screen>
+The option `services.httpd.enabl' defined in `/etc/nixos/configuration.nix' does not exist.
+</screen>
+    Likewise, values in option definitions must have a correct type.  For
+    instance, <option>services.httpd.enable</option> must be a Boolean
+    (<literal>true</literal> or <literal>false</literal>).  Trying to give
+    it a value of another type, such as a string, will cause an error:
+    <screen>
+The option value `services.httpd.enable' in `/etc/nixos/configuration.nix' is not a boolean.
+</screen>
+    
+</para>
+
+<para>Options have various types of values.  The most important are:
+    
+    <variablelist>
+        <varlistentry>
+            <term>Strings</term>
+            <listitem>
+                <para>Strings are enclosed in double quotes, e.g.
+                    
+                    <programlisting>
+networking.hostName = "dexter";
+</programlisting>
+                    
+                    Special characters can be escaped by prefixing them with a
+                    backslash (e.g. <literal>\"</literal>).</para>
+                
+                <para>Multi-line strings can be enclosed in <emphasis>double
+                    single quotes</emphasis>, e.g.
+                    
+                    <programlisting>
+networking.extraHosts =
+  ''
+    127.0.0.2 other-localhost
+    10.0.0.1 server
+  '';
+</programlisting>
+                    
+                    The main difference is that preceding whitespace is
+                    automatically stripped from each line, and that characters like
+                    <literal>"</literal> and <literal>\</literal> are not special
+                    (making it more convenient for including things like shell
+                    code).</para>
+            </listitem>
+        </varlistentry>
+        
+        <varlistentry>
+            <term>Booleans</term>
+            <listitem>
+                <para>These can be <literal>true</literal> or
+                    <literal>false</literal>, e.g.
+                    
+                    <programlisting>
+networking.firewall.enable = true;
+networking.firewall.allowPing = false;
+</programlisting>
+                </para>
+            </listitem>
+        </varlistentry>
+        
+        <varlistentry>
+            <term>Integers</term>
+            <listitem>
+                <para>For example,
+                    
+                    <programlisting>
+boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 60;
+</programlisting>
+                    
+                    (Note that here the attribute name
+                    <literal>net.ipv4.tcp_keepalive_time</literal> is enclosed in
+                    quotes to prevent it from being interpreted as a set named
+                    <literal>net</literal> containing a set named
+                    <literal>ipv4</literal>, and so on.  This is because it’s not a
+                    NixOS option but the literal name of a Linux kernel
+                    setting.)</para>
+            </listitem>
+        </varlistentry>
+        
+        <varlistentry>
+            <term>Sets</term>
+            <listitem>
+                <para>Sets were introduced above.  They are name/value pairs
+                    enclosed in braces, as in the option definition
+                    
+                    <programlisting>
+fileSystems."/boot" =
+  { device = "/dev/sda1";
+    fsType = "ext4";
+    options = "rw,data=ordered,relatime";
+  };
+</programlisting>
+                </para>
+            </listitem>
+        </varlistentry>
+        
+        <varlistentry>
+            <term>Lists</term>
+            <listitem>
+                <para>The important thing to note about lists is that list
+                    elements are separated by whitespace, like this:
+                    
+                    <programlisting>
+boot.kernelModules = [ "fuse" "kvm-intel" "coretemp" ];
+</programlisting>
+                    
+                    List elements can be any other type, e.g. sets:
+                    
+                    <programlisting>
+swapDevices = [ { device = "/dev/disk/by-label/swap"; } ];
+</programlisting>
+                </para>
+            </listitem>
+        </varlistentry>
+        
+        <varlistentry>
+            <term>Packages</term>
+            <listitem>
+                <para>Usually, the packages you need are already part of the Nix
+                    Packages collection, which is a set that can be accessed through
+                    the function argument <varname>pkgs</varname>.  Typical uses:
+                    
+                    <programlisting>
+environment.systemPackages =
+  [ pkgs.thunderbird
+    pkgs.emacs
+  ];
+
+postgresql.package = pkgs.postgresql90;
+</programlisting>
+                    
+                    The latter option definition changes the default PostgreSQL
+                    package used by NixOS’s PostgreSQL service to 9.0.  For more
+                    information on packages, including how to add new ones, see
+                    <xref linkend="sec-custom-packages"/>.</para>
+            </listitem>
+        </varlistentry>
+        
+    </variablelist>
+    
+</para>
+
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/config-syntax.xml b/nixos/doc/manual/configuration/config-syntax.xml
new file mode 100644
index 000000000000..6eedf11c4b88
--- /dev/null
+++ b/nixos/doc/manual/configuration/config-syntax.xml
@@ -0,0 +1,27 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-configuration-syntax">
+    
+    <title>Configuration Syntax</title>
+    
+    <para>The NixOS configuration file
+        <filename>/etc/nixos/configuration.nix</filename> is actually a
+        <emphasis>Nix expression</emphasis>, which is the Nix package
+        manager’s purely functional language for describing how to build
+        packages and configurations.  This means you have all the expressive
+        power of that language at your disposal, including the ability to
+        abstract over common patterns, which is very useful when managing
+        complex systems.  The syntax and semantics of the Nix language are
+        fully described in the <link
+            xlink:href="http://nixos.org/nix/manual/#chap-writing-nix-expressions">Nix
+            manual</link>, but here we give a short overview of the most important
+        constructs useful in NixOS configuration files.</para>
+
+    <xi:include href="config-file.xml" />
+    <xi:include href="abstractions.xml" />
+    <xi:include href="modularity.xml" />
+    <xi:include href="summary.xml" />
+
+</chapter>
diff --git a/nixos/doc/manual/configuration/config_file.xml b/nixos/doc/manual/configuration/config_file.xml
deleted file mode 100644
index d9df79479922..000000000000
--- a/nixos/doc/manual/configuration/config_file.xml
+++ /dev/null
@@ -1,215 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-configuration-file">
-
-<info>
-    <title>NixOS Configuration File</title>
-</info>
-    
-    <para>The NixOS configuration file generally looks like this:
-    
-    <programlisting>
-{ config, pkgs, ... }:
-
-{ <replaceable>option definitions</replaceable>
-}
-</programlisting>
-    
-    The first line (<literal>{ config, pkgs, ... }:</literal>) denotes
-    that this is actually a function that takes at least the two arguments
-    <varname>config</varname> and <varname>pkgs</varname>.  (These are
-    explained later.)  The function returns a <emphasis>set</emphasis> of
-    option definitions (<literal>{ <replaceable>...</replaceable> }</literal>).  These definitions have the
-    form <literal><replaceable>name</replaceable> =
-        <replaceable>value</replaceable></literal>, where
-    <replaceable>name</replaceable> is the name of an option and
-    <replaceable>value</replaceable> is its value.  For example,
-    
-    <programlisting>
-{ config, pkgs, ... }:
-
-{ services.httpd.enable = true;
-  services.httpd.adminAddr = "alice@example.org";
-  services.httpd.documentRoot = "/webroot";
-}
-</programlisting>
-    
-    defines a configuration with three option definitions that together
-    enable the Apache HTTP Server with <filename>/webroot</filename> as
-    the document root.</para>
-
-<para>Sets can be nested, and in fact dots in option names are
-    shorthand for defining a set containing another set.  For instance,
-    <option>services.httpd.enable</option> defines a set named
-    <varname>services</varname> that contains a set named
-    <varname>httpd</varname>, which in turn contains an option definition
-    named <varname>enable</varname> with value <literal>true</literal>.
-    This means that the example above can also be written as:
-    
-    <programlisting>
-{ config, pkgs, ... }:
-
-{ services = {
-    httpd = {
-      enable = true;
-      adminAddr = "alice@example.org";
-      documentRoot = "/webroot";
-    };
-  };
-}
-</programlisting>
-    
-    which may be more convenient if you have lots of option definitions
-    that share the same prefix (such as
-    <literal>services.httpd</literal>).</para>
-
-<para>NixOS checks your option definitions for correctness.  For
-    instance, if you try to define an option that doesn’t exist (that is,
-    doesn’t have a corresponding <emphasis>option declaration</emphasis>),
-    <command>nixos-rebuild</command> will give an error like:
-    <screen>
-The option `services.httpd.enabl' defined in `/etc/nixos/configuration.nix' does not exist.
-</screen>
-    Likewise, values in option definitions must have a correct type.  For
-    instance, <option>services.httpd.enable</option> must be a Boolean
-    (<literal>true</literal> or <literal>false</literal>).  Trying to give
-    it a value of another type, such as a string, will cause an error:
-    <screen>
-The option value `services.httpd.enable' in `/etc/nixos/configuration.nix' is not a boolean.
-</screen>
-    
-</para>
-
-<para>Options have various types of values.  The most important are:
-    
-    <variablelist>
-        <varlistentry>
-            <term>Strings</term>
-            <listitem>
-                <para>Strings are enclosed in double quotes, e.g.
-                    
-                    <programlisting>
-networking.hostName = "dexter";
-</programlisting>
-                    
-                    Special characters can be escaped by prefixing them with a
-                    backslash (e.g. <literal>\"</literal>).</para>
-                
-                <para>Multi-line strings can be enclosed in <emphasis>double
-                    single quotes</emphasis>, e.g.
-                    
-                    <programlisting>
-networking.extraHosts =
-  ''
-    127.0.0.2 other-localhost
-    10.0.0.1 server
-  '';
-</programlisting>
-                    
-                    The main difference is that preceding whitespace is
-                    automatically stripped from each line, and that characters like
-                    <literal>"</literal> and <literal>\</literal> are not special
-                    (making it more convenient for including things like shell
-                    code).</para>
-            </listitem>
-        </varlistentry>
-        
-        <varlistentry>
-            <term>Booleans</term>
-            <listitem>
-                <para>These can be <literal>true</literal> or
-                    <literal>false</literal>, e.g.
-                    
-                    <programlisting>
-networking.firewall.enable = true;
-networking.firewall.allowPing = false;
-</programlisting>
-                </para>
-            </listitem>
-        </varlistentry>
-        
-        <varlistentry>
-            <term>Integers</term>
-            <listitem>
-                <para>For example,
-                    
-                    <programlisting>
-boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 60;
-</programlisting>
-                    
-                    (Note that here the attribute name
-                    <literal>net.ipv4.tcp_keepalive_time</literal> is enclosed in
-                    quotes to prevent it from being interpreted as a set named
-                    <literal>net</literal> containing a set named
-                    <literal>ipv4</literal>, and so on.  This is because it’s not a
-                    NixOS option but the literal name of a Linux kernel
-                    setting.)</para>
-            </listitem>
-        </varlistentry>
-        
-        <varlistentry>
-            <term>Sets</term>
-            <listitem>
-                <para>Sets were introduced above.  They are name/value pairs
-                    enclosed in braces, as in the option definition
-                    
-                    <programlisting>
-fileSystems."/boot" =
-  { device = "/dev/sda1";
-    fsType = "ext4";
-    options = "rw,data=ordered,relatime";
-  };
-</programlisting>
-                </para>
-            </listitem>
-        </varlistentry>
-        
-        <varlistentry>
-            <term>Lists</term>
-            <listitem>
-                <para>The important thing to note about lists is that list
-                    elements are separated by whitespace, like this:
-                    
-                    <programlisting>
-boot.kernelModules = [ "fuse" "kvm-intel" "coretemp" ];
-</programlisting>
-                    
-                    List elements can be any other type, e.g. sets:
-                    
-                    <programlisting>
-swapDevices = [ { device = "/dev/disk/by-label/swap"; } ];
-</programlisting>
-                </para>
-            </listitem>
-        </varlistentry>
-        
-        <varlistentry>
-            <term>Packages</term>
-            <listitem>
-                <para>Usually, the packages you need are already part of the Nix
-                    Packages collection, which is a set that can be accessed through
-                    the function argument <varname>pkgs</varname>.  Typical uses:
-                    
-                    <programlisting>
-environment.systemPackages =
-  [ pkgs.thunderbird
-    pkgs.emacs
-  ];
-
-postgresql.package = pkgs.postgresql90;
-</programlisting>
-                    
-                    The latter option definition changes the default PostgreSQL
-                    package used by NixOS’s PostgreSQL service to 9.0.  For more
-                    information on packages, including how to add new ones, see
-                    <xref linkend="sec-custom-packages"/>.</para>
-            </listitem>
-        </varlistentry>
-        
-    </variablelist>
-    
-</para>
-
-</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/config_syntax.xml b/nixos/doc/manual/configuration/config_syntax.xml
deleted file mode 100644
index c35107ecb932..000000000000
--- a/nixos/doc/manual/configuration/config_syntax.xml
+++ /dev/null
@@ -1,27 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-configuration-syntax">
-    
-    <title>Configuration Syntax</title>
-    
-    <para>The NixOS configuration file
-        <filename>/etc/nixos/configuration.nix</filename> is actually a
-        <emphasis>Nix expression</emphasis>, which is the Nix package
-        manager’s purely functional language for describing how to build
-        packages and configurations.  This means you have all the expressive
-        power of that language at your disposal, including the ability to
-        abstract over common patterns, which is very useful when managing
-        complex systems.  The syntax and semantics of the Nix language are
-        fully described in the <link
-            xlink:href="http://nixos.org/nix/manual/#chap-writing-nix-expressions">Nix
-            manual</link>, but here we give a short overview of the most important
-        constructs useful in NixOS configuration files.</para>
-
-    <xi:include href="config_file.xml" />
-    <xi:include href="abstractions.xml" />
-    <xi:include href="modularity.xml" />
-    <xi:include href="summary.xml" />
-
-</chapter>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/configuration.xml b/nixos/doc/manual/configuration/configuration.xml
index 4fd10970fcb1..11bb027e5613 100644
--- a/nixos/doc/manual/configuration/configuration.xml
+++ b/nixos/doc/manual/configuration/configuration.xml
@@ -14,13 +14,13 @@
       effect after you run <command>nixos-rebuild</command>.</para>
   </partintro>
 
-  <xi:include href="config_syntax.xml" />
-  <xi:include href="package_mgmt.xml" />
-  <xi:include href="user_mgmt.xml" />
-  <xi:include href="file_systems.xml" />
-  <xi:include href="x_windows.xml" />
+  <xi:include href="config-syntax.xml" />
+  <xi:include href="package-mgmt.xml" />
+  <xi:include href="user-mgmt.xml" />
+  <xi:include href="file-systems.xml" />
+  <xi:include href="x-windows.xml" />
   <xi:include href="networking.xml" />
-  <xi:include href="linux_kernel.xml" />
+  <xi:include href="linux-kernel.xml" />
 
 
 <!-- Apache; libvirtd virtualisation -->
diff --git a/nixos/doc/manual/configuration/customizing-packages.xml b/nixos/doc/manual/configuration/customizing-packages.xml
new file mode 100644
index 000000000000..c364a7ed2429
--- /dev/null
+++ b/nixos/doc/manual/configuration/customizing-packages.xml
@@ -0,0 +1,92 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-customising-packages">
+    
+    <title>Customizing Packages</title>
+    
+    <para>Some packages in Nixpkgs have options to enable or disable
+        optional functionality or change other aspects of the package.  For
+        instance, the Firefox wrapper package (which provides Firefox with a
+        set of plugins such as the Adobe Flash player) has an option to enable
+        the Google Talk plugin.  It can be set in
+        <filename>configuration.nix</filename> as follows:
+        
+        <filename>
+            nixpkgs.config.firefox.enableGoogleTalkPlugin = true;
+        </filename>
+    </para>
+    
+    <warning><para>Unfortunately, Nixpkgs currently lacks a way to query
+        available configuration options.</para></warning>
+    
+    <para>Apart from high-level options, it’s possible to tweak a package
+        in almost arbitrary ways, such as changing or disabling dependencies
+        of a package.  For instance, the Emacs package in Nixpkgs by default
+        has a dependency on GTK+ 2.  If you want to build it against GTK+ 3,
+        you can specify that as follows:
+        
+        <programlisting>
+environment.systemPackages = [ (pkgs.emacs.override { gtk = pkgs.gtk3; }) ];
+</programlisting>
+        
+        The function <varname>override</varname> performs the call to the Nix
+        function that produces Emacs, with the original arguments amended by
+        the set of arguments specified by you.  So here the function argument
+        <varname>gtk</varname> gets the value <literal>pkgs.gtk3</literal>,
+        causing Emacs to depend on GTK+ 3.  (The parentheses are necessary
+        because in Nix, function application binds more weakly than list
+        construction, so without them,
+        <literal>environment.systemPackages</literal> would be a list with two
+        elements.)</para>
+    
+    <para>Even greater customisation is possible using the function
+        <varname>overrideDerivation</varname>.  While the
+        <varname>override</varname> mechanism above overrides the arguments of
+        a package function, <varname>overrideDerivation</varname> allows
+        changing the <emphasis>result</emphasis> of the function.  This
+        permits changing any aspect of the package, such as the source code.
+        For instance, if you want to override the source code of Emacs, you
+        can say:
+        
+        <programlisting>
+environment.systemPackages =
+  [ (pkgs.lib.overrideDerivation pkgs.emacs (attrs: {
+      name = "emacs-25.0-pre";
+      src = /path/to/my/emacs/tree;
+    }))
+  ];
+</programlisting>
+        
+        Here, <varname>overrideDerivation</varname> takes the Nix derivation
+        specified by <varname>pkgs.emacs</varname> and produces a new
+        derivation in which the original’s <literal>name</literal> and
+        <literal>src</literal> attribute have been replaced by the given
+        values.  The original attributes are accessible via
+        <varname>attrs</varname>.</para>
+    
+    <para>The overrides shown above are not global.  They do not affect
+        the original package; other packages in Nixpkgs continue to depend on
+        the original rather than the customised package.  This means that if
+        another package in your system depends on the original package, you
+        end up with two instances of the package.  If you want to have
+        everything depend on your customised instance, you can apply a
+        <emphasis>global</emphasis> override as follows:
+        
+        <screen>
+nixpkgs.config.packageOverrides = pkgs:
+  { emacs = pkgs.emacs.override { gtk = pkgs.gtk3; };
+  };
+</screen>
+        
+        The effect of this definition is essentially equivalent to modifying
+        the <literal>emacs</literal> attribute in the Nixpkgs source tree.
+        Any package in Nixpkgs that depends on <literal>emacs</literal> will
+        be passed your customised instance.  (However, the value
+        <literal>pkgs.emacs</literal> in
+        <varname>nixpkgs.config.packageOverrides</varname> refers to the
+        original rather than overridden instance, to prevent an infinite
+        recursion.)</para>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/customizing_packages.xml b/nixos/doc/manual/configuration/customizing_packages.xml
deleted file mode 100644
index c364a7ed2429..000000000000
--- a/nixos/doc/manual/configuration/customizing_packages.xml
+++ /dev/null
@@ -1,92 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-customising-packages">
-    
-    <title>Customizing Packages</title>
-    
-    <para>Some packages in Nixpkgs have options to enable or disable
-        optional functionality or change other aspects of the package.  For
-        instance, the Firefox wrapper package (which provides Firefox with a
-        set of plugins such as the Adobe Flash player) has an option to enable
-        the Google Talk plugin.  It can be set in
-        <filename>configuration.nix</filename> as follows:
-        
-        <filename>
-            nixpkgs.config.firefox.enableGoogleTalkPlugin = true;
-        </filename>
-    </para>
-    
-    <warning><para>Unfortunately, Nixpkgs currently lacks a way to query
-        available configuration options.</para></warning>
-    
-    <para>Apart from high-level options, it’s possible to tweak a package
-        in almost arbitrary ways, such as changing or disabling dependencies
-        of a package.  For instance, the Emacs package in Nixpkgs by default
-        has a dependency on GTK+ 2.  If you want to build it against GTK+ 3,
-        you can specify that as follows:
-        
-        <programlisting>
-environment.systemPackages = [ (pkgs.emacs.override { gtk = pkgs.gtk3; }) ];
-</programlisting>
-        
-        The function <varname>override</varname> performs the call to the Nix
-        function that produces Emacs, with the original arguments amended by
-        the set of arguments specified by you.  So here the function argument
-        <varname>gtk</varname> gets the value <literal>pkgs.gtk3</literal>,
-        causing Emacs to depend on GTK+ 3.  (The parentheses are necessary
-        because in Nix, function application binds more weakly than list
-        construction, so without them,
-        <literal>environment.systemPackages</literal> would be a list with two
-        elements.)</para>
-    
-    <para>Even greater customisation is possible using the function
-        <varname>overrideDerivation</varname>.  While the
-        <varname>override</varname> mechanism above overrides the arguments of
-        a package function, <varname>overrideDerivation</varname> allows
-        changing the <emphasis>result</emphasis> of the function.  This
-        permits changing any aspect of the package, such as the source code.
-        For instance, if you want to override the source code of Emacs, you
-        can say:
-        
-        <programlisting>
-environment.systemPackages =
-  [ (pkgs.lib.overrideDerivation pkgs.emacs (attrs: {
-      name = "emacs-25.0-pre";
-      src = /path/to/my/emacs/tree;
-    }))
-  ];
-</programlisting>
-        
-        Here, <varname>overrideDerivation</varname> takes the Nix derivation
-        specified by <varname>pkgs.emacs</varname> and produces a new
-        derivation in which the original’s <literal>name</literal> and
-        <literal>src</literal> attribute have been replaced by the given
-        values.  The original attributes are accessible via
-        <varname>attrs</varname>.</para>
-    
-    <para>The overrides shown above are not global.  They do not affect
-        the original package; other packages in Nixpkgs continue to depend on
-        the original rather than the customised package.  This means that if
-        another package in your system depends on the original package, you
-        end up with two instances of the package.  If you want to have
-        everything depend on your customised instance, you can apply a
-        <emphasis>global</emphasis> override as follows:
-        
-        <screen>
-nixpkgs.config.packageOverrides = pkgs:
-  { emacs = pkgs.emacs.override { gtk = pkgs.gtk3; };
-  };
-</screen>
-        
-        The effect of this definition is essentially equivalent to modifying
-        the <literal>emacs</literal> attribute in the Nixpkgs source tree.
-        Any package in Nixpkgs that depends on <literal>emacs</literal> will
-        be passed your customised instance.  (However, the value
-        <literal>pkgs.emacs</literal> in
-        <varname>nixpkgs.config.packageOverrides</varname> refers to the
-        original rather than overridden instance, to prevent an infinite
-        recursion.)</para>
-    
-</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/declarative-packages.xml b/nixos/doc/manual/configuration/declarative-packages.xml
new file mode 100644
index 000000000000..71b203c0736d
--- /dev/null
+++ b/nixos/doc/manual/configuration/declarative-packages.xml
@@ -0,0 +1,43 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-declarative-package-mgmt">
+    
+    <title>Declarative Package Management</title>
+    
+    <para>With declarative package management, you specify which packages
+        you want on your system by setting the option
+        <option>environment.systemPackages</option>.  For instance, adding the
+        following line to <filename>configuration.nix</filename> enables the
+        Mozilla Thunderbird email application:
+        
+        <programlisting>
+environment.systemPackages = [ pkgs.thunderbird ];
+</programlisting>
+        
+        The effect of this specification is that the Thunderbird package from
+        Nixpkgs will be built or downloaded as part of the system when you run
+        <command>nixos-rebuild switch</command>.</para>
+    
+    <para>You can get a list of the available packages as follows:
+        <screen>
+$ nix-env -qaP '*' --description
+nixos.pkgs.firefox   firefox-23.0   Mozilla Firefox - the browser, reloaded
+<replaceable>...</replaceable>
+</screen>
+        
+        The first column in the output is the <emphasis>attribute
+            name</emphasis>, such as
+        <literal>nixos.pkgs.thunderbird</literal>. (The
+        <literal>nixos</literal> prefix allows distinguishing between
+        different channels that you might have.)</para>
+    
+    <para>To “uninstall” a package, simply remove it from
+        <option>environment.systemPackages</option> and run
+        <command>nixos-rebuild switch</command>.</para>
+    
+    <xi:include href="customizing-packages.xml" />
+    <xi:include href="adding-custom-packages.xml" />
+    
+</section>
diff --git a/nixos/doc/manual/configuration/declarative_packages.xml b/nixos/doc/manual/configuration/declarative_packages.xml
deleted file mode 100644
index ba6ec35c2090..000000000000
--- a/nixos/doc/manual/configuration/declarative_packages.xml
+++ /dev/null
@@ -1,43 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-declarative-package-mgmt">
-    
-    <title>Declarative Package Management</title>
-    
-    <para>With declarative package management, you specify which packages
-        you want on your system by setting the option
-        <option>environment.systemPackages</option>.  For instance, adding the
-        following line to <filename>configuration.nix</filename> enables the
-        Mozilla Thunderbird email application:
-        
-        <programlisting>
-environment.systemPackages = [ pkgs.thunderbird ];
-</programlisting>
-        
-        The effect of this specification is that the Thunderbird package from
-        Nixpkgs will be built or downloaded as part of the system when you run
-        <command>nixos-rebuild switch</command>.</para>
-    
-    <para>You can get a list of the available packages as follows:
-        <screen>
-$ nix-env -qaP '*' --description
-nixos.pkgs.firefox   firefox-23.0   Mozilla Firefox - the browser, reloaded
-<replaceable>...</replaceable>
-</screen>
-        
-        The first column in the output is the <emphasis>attribute
-            name</emphasis>, such as
-        <literal>nixos.pkgs.thunderbird</literal>. (The
-        <literal>nixos</literal> prefix allows distinguishing between
-        different channels that you might have.)</para>
-    
-    <para>To “uninstall” a package, simply remove it from
-        <option>environment.systemPackages</option> and run
-        <command>nixos-rebuild switch</command>.</para>
-    
-    <xi:include href="customizing_packages.xml" />
-    <xi:include href="adding_custom_packages.xml" />
-    
-</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/file-systems.xml b/nixos/doc/manual/configuration/file-systems.xml
new file mode 100644
index 000000000000..cd1048813291
--- /dev/null
+++ b/nixos/doc/manual/configuration/file-systems.xml
@@ -0,0 +1,40 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="ch-file-systems">
+    
+    <title>File Systems</title>
+    
+    <para>You can define file systems using the
+        <option>fileSystems</option> configuration option.  For instance, the
+        following definition causes NixOS to mount the Ext4 file system on
+        device <filename>/dev/disk/by-label/data</filename> onto the mount
+        point <filename>/data</filename>:
+        
+        <programlisting>
+fileSystems."/data" =
+  { device = "/dev/disk/by-label/data";
+    fsType = "ext4";
+  };
+</programlisting>
+        
+        Mount points are created automatically if they don’t already exist.
+        For <option>device</option>, it’s best to use the topology-independent
+        device aliases in <filename>/dev/disk/by-label</filename> and
+        <filename>/dev/disk/by-uuid</filename>, as these don’t change if the
+        topology changes (e.g. if a disk is moved to another IDE
+        controller).</para>
+    
+    <para>You can usually omit the file system type
+        (<option>fsType</option>), since <command>mount</command> can usually
+        detect the type and load the necessary kernel module automatically.
+        However, if the file system is needed at early boot (in the initial
+        ramdisk) and is not <literal>ext2</literal>, <literal>ext3</literal>
+        or <literal>ext4</literal>, then it’s best to specify
+        <option>fsType</option> to ensure that the kernel module is
+        available.</para>
+    
+    <xi:include href="LUKS-file-systems.xml" />
+    
+</chapter>
diff --git a/nixos/doc/manual/configuration/file_systems.xml b/nixos/doc/manual/configuration/file_systems.xml
deleted file mode 100644
index f0a0aee5e434..000000000000
--- a/nixos/doc/manual/configuration/file_systems.xml
+++ /dev/null
@@ -1,75 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="ch-file-systems">
-    
-    <title>File Systems</title>
-    
-    <para>You can define file systems using the
-        <option>fileSystems</option> configuration option.  For instance, the
-        following definition causes NixOS to mount the Ext4 file system on
-        device <filename>/dev/disk/by-label/data</filename> onto the mount
-        point <filename>/data</filename>:
-        
-        <programlisting>
-fileSystems."/data" =
-  { device = "/dev/disk/by-label/data";
-    fsType = "ext4";
-  };
-</programlisting>
-        
-        Mount points are created automatically if they don’t already exist.
-        For <option>device</option>, it’s best to use the topology-independent
-        device aliases in <filename>/dev/disk/by-label</filename> and
-        <filename>/dev/disk/by-uuid</filename>, as these don’t change if the
-        topology changes (e.g. if a disk is moved to another IDE
-        controller).</para>
-    
-    <para>You can usually omit the file system type
-        (<option>fsType</option>), since <command>mount</command> can usually
-        detect the type and load the necessary kernel module automatically.
-        However, if the file system is needed at early boot (in the initial
-        ramdisk) and is not <literal>ext2</literal>, <literal>ext3</literal>
-        or <literal>ext4</literal>, then it’s best to specify
-        <option>fsType</option> to ensure that the kernel module is
-        available.</para>
-    
-    <section><title>LUKS-encrypted file systems</title>
-        
-        <para>NixOS supports file systems that are encrypted using
-            <emphasis>LUKS</emphasis> (Linux Unified Key Setup).  For example,
-            here is how you create an encrypted Ext4 file system on the device
-            <filename>/dev/sda2</filename>:
-            
-            <screen>
-$ cryptsetup luksFormat /dev/sda2
-
-WARNING!
-========
-This will overwrite data on /dev/sda2 irrevocably.
-
-Are you sure? (Type uppercase yes): YES
-Enter LUKS passphrase: ***
-Verify passphrase: ***
-
-$ cryptsetup luksOpen /dev/sda2 crypted
-Enter passphrase for /dev/sda2: ***
-
-$ mkfs.ext4 /dev/mapper/crypted
-</screen>
-            
-            To ensure that this file system is automatically mounted at boot time
-            as <filename>/</filename>, add the following to
-            <filename>configuration.nix</filename>:
-            
-            <programlisting>
-boot.initrd.luks.devices = [ { device = "/dev/sda2"; name = "crypted"; } ];
-fileSystems."/".device = "/dev/mapper/crypted";
-</programlisting>
-            
-        </para>
-        
-    </section>
-    
-</chapter>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ipv4-config.xml b/nixos/doc/manual/configuration/ipv4-config.xml
new file mode 100644
index 000000000000..aba197302000
--- /dev/null
+++ b/nixos/doc/manual/configuration/ipv4-config.xml
@@ -0,0 +1,47 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-ipv4">
+    
+    <title>IPv4 Configuration</title>
+    
+    <para>By default, NixOS uses DHCP (specifically,
+        <command>dhcpcd</command>) to automatically configure network
+        interfaces.  However, you can configure an interface manually as
+        follows:
+        
+        <programlisting>
+networking.interfaces.eth0 = { ipAddress = "192.168.1.2"; prefixLength = 24; };
+</programlisting>
+        
+        (The network prefix can also be specified using the option
+        <literal>subnetMask</literal>,
+        e.g. <literal>"255.255.255.0"</literal>, but this is deprecated.)
+        Typically you’ll also want to set a default gateway and set of name
+        servers:
+        
+        <programlisting>
+networking.defaultGateway = "192.168.1.1";
+networking.nameservers = [ "8.8.8.8" ];
+</programlisting>
+        
+    </para>
+    
+    <note><para>Statically configured interfaces are set up by the systemd
+        service
+        <replaceable>interface-name</replaceable><literal>-cfg.service</literal>.
+        The default gateway and name server configuration is performed by
+        <literal>network-setup.service</literal>.</para></note>
+    
+    <para>The host name is set using <option>networking.hostName</option>:
+        
+        <programlisting>
+networking.hostName = "cartman";
+</programlisting>
+        
+        The default host name is <literal>nixos</literal>.  Set it to the
+        empty string (<literal>""</literal>) to allow the DHCP server to
+        provide the host name.</para>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ipv4_config.xml b/nixos/doc/manual/configuration/ipv4_config.xml
deleted file mode 100644
index aba197302000..000000000000
--- a/nixos/doc/manual/configuration/ipv4_config.xml
+++ /dev/null
@@ -1,47 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-ipv4">
-    
-    <title>IPv4 Configuration</title>
-    
-    <para>By default, NixOS uses DHCP (specifically,
-        <command>dhcpcd</command>) to automatically configure network
-        interfaces.  However, you can configure an interface manually as
-        follows:
-        
-        <programlisting>
-networking.interfaces.eth0 = { ipAddress = "192.168.1.2"; prefixLength = 24; };
-</programlisting>
-        
-        (The network prefix can also be specified using the option
-        <literal>subnetMask</literal>,
-        e.g. <literal>"255.255.255.0"</literal>, but this is deprecated.)
-        Typically you’ll also want to set a default gateway and set of name
-        servers:
-        
-        <programlisting>
-networking.defaultGateway = "192.168.1.1";
-networking.nameservers = [ "8.8.8.8" ];
-</programlisting>
-        
-    </para>
-    
-    <note><para>Statically configured interfaces are set up by the systemd
-        service
-        <replaceable>interface-name</replaceable><literal>-cfg.service</literal>.
-        The default gateway and name server configuration is performed by
-        <literal>network-setup.service</literal>.</para></note>
-    
-    <para>The host name is set using <option>networking.hostName</option>:
-        
-        <programlisting>
-networking.hostName = "cartman";
-</programlisting>
-        
-        The default host name is <literal>nixos</literal>.  Set it to the
-        empty string (<literal>""</literal>) to allow the DHCP server to
-        provide the host name.</para>
-    
-</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ipv6-config.xml b/nixos/doc/manual/configuration/ipv6-config.xml
new file mode 100644
index 000000000000..800f1eb7c213
--- /dev/null
+++ b/nixos/doc/manual/configuration/ipv6-config.xml
@@ -0,0 +1,20 @@
+<section 
+    xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-ipv6">
+    
+    <title>IPv6 configuration</title>
+    
+    <para>IPv6 is enabled by default.  Stateless address autoconfiguration
+        is used to automatically assign IPv6 addresses to all interfaces.  You
+        can disable IPv6 support globally by setting:
+        
+        <programlisting>
+networking.enableIPv6 = false;
+</programlisting>
+        
+    </para>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ipv6_config.xml b/nixos/doc/manual/configuration/ipv6_config.xml
deleted file mode 100644
index 800f1eb7c213..000000000000
--- a/nixos/doc/manual/configuration/ipv6_config.xml
+++ /dev/null
@@ -1,20 +0,0 @@
-<section 
-    xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-ipv6">
-    
-    <title>IPv6 configuration</title>
-    
-    <para>IPv6 is enabled by default.  Stateless address autoconfiguration
-        is used to automatically assign IPv6 addresses to all interfaces.  You
-        can disable IPv6 support globally by setting:
-        
-        <programlisting>
-networking.enableIPv6 = false;
-</programlisting>
-        
-    </para>
-    
-</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/linux-kernel.xml b/nixos/doc/manual/configuration/linux-kernel.xml
new file mode 100644
index 000000000000..99b9cfeaff63
--- /dev/null
+++ b/nixos/doc/manual/configuration/linux-kernel.xml
@@ -0,0 +1,69 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-kernel-config">
+    
+    <title>Linux Kernel</title>
+    
+    <para>You can override the Linux kernel and associated packages using
+        the option <option>boot.kernelPackages</option>.  For instance, this
+        selects the Linux 3.10 kernel:
+        <programlisting>
+boot.kernelPackages = pkgs.linuxPackages_3_10;
+</programlisting>
+        Note that this not only replaces the kernel, but also packages that
+        are specific to the kernel version, such as the NVIDIA video drivers.
+        This ensures that driver packages are consistent with the
+        kernel.</para>
+    
+    <para>The default Linux kernel configuration should be fine for most users. You can see the configuration of your current kernel with the following command:
+        <programlisting>
+cat /proc/config.gz | gunzip
+</programlisting>
+        If you want to change the kernel configuration, you can use the
+        <option>packageOverrides</option> feature (see <xref
+            linkend="sec-customising-packages" />).  For instance, to enable
+        support for the kernel debugger KGDB:
+        
+        <programlisting>
+nixpkgs.config.packageOverrides = pkgs:
+  { linux_3_4 = pkgs.linux_3_4.override {
+      extraConfig =
+        ''
+          KGDB y
+        '';
+    };
+  };
+</programlisting>
+        
+        <varname>extraConfig</varname> takes a list of Linux kernel
+        configuration options, one per line.  The name of the option should
+        not include the prefix <literal>CONFIG_</literal>.  The option value
+        is typically <literal>y</literal>, <literal>n</literal> or
+        <literal>m</literal> (to build something as a kernel module).</para>
+    
+    <para>Kernel modules for hardware devices are generally loaded
+        automatically by <command>udev</command>.  You can force a module to
+        be loaded via <option>boot.kernelModules</option>, e.g.
+        <programlisting>
+boot.kernelModules = [ "fuse" "kvm-intel" "coretemp" ];
+</programlisting>
+        If the module is required early during the boot (e.g. to mount the
+        root file system), you can use
+        <option>boot.initrd.extraKernelModules</option>:
+        <programlisting>
+boot.initrd.extraKernelModules = [ "cifs" ];
+</programlisting>
+        This causes the specified modules and their dependencies to be added
+        to the initial ramdark.</para>
+    
+    <para>Kernel runtime parameters can be set through
+        <option>boot.kernel.sysctl</option>, e.g.
+        <programlisting>
+boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 120;
+</programlisting>
+        sets the kernel’s TCP keepalive time to 120 seconds.  To see the
+        available parameters, run <command>sysctl -a</command>.</para>
+    
+</chapter>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/linux_kernel.xml b/nixos/doc/manual/configuration/linux_kernel.xml
deleted file mode 100644
index 99b9cfeaff63..000000000000
--- a/nixos/doc/manual/configuration/linux_kernel.xml
+++ /dev/null
@@ -1,69 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-kernel-config">
-    
-    <title>Linux Kernel</title>
-    
-    <para>You can override the Linux kernel and associated packages using
-        the option <option>boot.kernelPackages</option>.  For instance, this
-        selects the Linux 3.10 kernel:
-        <programlisting>
-boot.kernelPackages = pkgs.linuxPackages_3_10;
-</programlisting>
-        Note that this not only replaces the kernel, but also packages that
-        are specific to the kernel version, such as the NVIDIA video drivers.
-        This ensures that driver packages are consistent with the
-        kernel.</para>
-    
-    <para>The default Linux kernel configuration should be fine for most users. You can see the configuration of your current kernel with the following command:
-        <programlisting>
-cat /proc/config.gz | gunzip
-</programlisting>
-        If you want to change the kernel configuration, you can use the
-        <option>packageOverrides</option> feature (see <xref
-            linkend="sec-customising-packages" />).  For instance, to enable
-        support for the kernel debugger KGDB:
-        
-        <programlisting>
-nixpkgs.config.packageOverrides = pkgs:
-  { linux_3_4 = pkgs.linux_3_4.override {
-      extraConfig =
-        ''
-          KGDB y
-        '';
-    };
-  };
-</programlisting>
-        
-        <varname>extraConfig</varname> takes a list of Linux kernel
-        configuration options, one per line.  The name of the option should
-        not include the prefix <literal>CONFIG_</literal>.  The option value
-        is typically <literal>y</literal>, <literal>n</literal> or
-        <literal>m</literal> (to build something as a kernel module).</para>
-    
-    <para>Kernel modules for hardware devices are generally loaded
-        automatically by <command>udev</command>.  You can force a module to
-        be loaded via <option>boot.kernelModules</option>, e.g.
-        <programlisting>
-boot.kernelModules = [ "fuse" "kvm-intel" "coretemp" ];
-</programlisting>
-        If the module is required early during the boot (e.g. to mount the
-        root file system), you can use
-        <option>boot.initrd.extraKernelModules</option>:
-        <programlisting>
-boot.initrd.extraKernelModules = [ "cifs" ];
-</programlisting>
-        This causes the specified modules and their dependencies to be added
-        to the initial ramdark.</para>
-    
-    <para>Kernel runtime parameters can be set through
-        <option>boot.kernel.sysctl</option>, e.g.
-        <programlisting>
-boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 120;
-</programlisting>
-        sets the kernel’s TCP keepalive time to 120 seconds.  To see the
-        available parameters, run <command>sysctl -a</command>.</para>
-    
-</chapter>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/network-manager.xml b/nixos/doc/manual/configuration/network-manager.xml
new file mode 100644
index 000000000000..6b03d9c2e7f7
--- /dev/null
+++ b/nixos/doc/manual/configuration/network-manager.xml
@@ -0,0 +1,27 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-networkmanager">
+    
+    <title>NetworkManager</title>
+    
+    <para>To facilitate network configuration, some desktop environments
+        use NetworkManager. You can enable NetworkManager by setting:
+        
+        <programlisting>
+services.networkmanager.enable = true;
+</programlisting>
+        
+        Some desktop managers (e.g., GNOME) enable NetworkManager
+        automatically for you.</para>
+    
+    <para>All users that should have permission to change network settings
+        must belong to the <code>networkmanager</code> group.</para>
+    
+    <note><para><code>services.networkmanager</code> and
+        <code>services.wireless</code> can not be enabled at the same time:
+        you can still connect to the wireless networks using
+        NetworkManager.</para></note>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/network_manager.xml b/nixos/doc/manual/configuration/network_manager.xml
deleted file mode 100644
index 6b03d9c2e7f7..000000000000
--- a/nixos/doc/manual/configuration/network_manager.xml
+++ /dev/null
@@ -1,27 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-networkmanager">
-    
-    <title>NetworkManager</title>
-    
-    <para>To facilitate network configuration, some desktop environments
-        use NetworkManager. You can enable NetworkManager by setting:
-        
-        <programlisting>
-services.networkmanager.enable = true;
-</programlisting>
-        
-        Some desktop managers (e.g., GNOME) enable NetworkManager
-        automatically for you.</para>
-    
-    <para>All users that should have permission to change network settings
-        must belong to the <code>networkmanager</code> group.</para>
-    
-    <note><para><code>services.networkmanager</code> and
-        <code>services.wireless</code> can not be enabled at the same time:
-        you can still connect to the wireless networks using
-        NetworkManager.</para></note>
-    
-</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/networking.xml b/nixos/doc/manual/configuration/networking.xml
index bbd50a627dc7..f47707cfd072 100644
--- a/nixos/doc/manual/configuration/networking.xml
+++ b/nixos/doc/manual/configuration/networking.xml
@@ -9,13 +9,13 @@
     
     <para>This section describes how to configure networking components on your NixOS machine.</para>
     
-    <xi:include href="network_manager.xml" />
+    <xi:include href="network-manager.xml" />
     <xi:include href="ssh.xml" />
-    <xi:include href="ipv4_config.xml" />
-    <xi:include href="ipv6_config.xml" />
+    <xi:include href="ipv4-config.xml" />
+    <xi:include href="ipv6-config.xml" />
     <xi:include href="firewall.xml" />
     <xi:include href="wireless.xml" />
-    <xi:include href="ad_hoc_network_config.xml" />
+    <xi:include href="ad-hoc-network-config.xml" />
     
     
     
@@ -31,4 +31,4 @@
     <!-- TODO: OpenVPN, NAT -->
     
     
-</chapter>
\ No newline at end of file
+</chapter>
diff --git a/nixos/doc/manual/configuration/package-mgmt.xml b/nixos/doc/manual/configuration/package-mgmt.xml
new file mode 100644
index 000000000000..b5c9168106d1
--- /dev/null
+++ b/nixos/doc/manual/configuration/package-mgmt.xml
@@ -0,0 +1,36 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-package-management">
+    
+    <title>Package Management</title>
+    
+    <para>This section describes how to add additional packages to your
+        system. NixOS has two distinct styles of package management:
+        
+        <itemizedlist>
+            
+            <listitem><para><emphasis>Declarative</emphasis>, where you declare
+                what packages you want in your
+                <filename>configuration.nix</filename>.  Every time you run
+                <command>nixos-rebuild</command>, NixOS will ensure that you get a
+                consistent set of binaries corresponding to your
+                specification.</para></listitem>
+            
+            <listitem><para><emphasis>Ad-hoc</emphasis>, where you install,
+                upgrade and uninstall packages via the <command>nix-env</command>
+                command.  This style allows mixing packages from different Nixpkgs
+                versions.  It’s the only choice for non-root
+                users.</para></listitem>
+            
+        </itemizedlist>
+        
+    </para>
+    
+    <xi:include href="declarative-packages.xml" />   
+    <xi:include href="ad-hoc-packages.xml" />
+    
+    
+    
+</chapter>
diff --git a/nixos/doc/manual/configuration/package_mgmt.xml b/nixos/doc/manual/configuration/package_mgmt.xml
deleted file mode 100644
index 8e93e30a28fc..000000000000
--- a/nixos/doc/manual/configuration/package_mgmt.xml
+++ /dev/null
@@ -1,36 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-package-management">
-    
-    <title>Package Management</title>
-    
-    <para>This section describes how to add additional packages to your
-        system. NixOS has two distinct styles of package management:
-        
-        <itemizedlist>
-            
-            <listitem><para><emphasis>Declarative</emphasis>, where you declare
-                what packages you want in your
-                <filename>configuration.nix</filename>.  Every time you run
-                <command>nixos-rebuild</command>, NixOS will ensure that you get a
-                consistent set of binaries corresponding to your
-                specification.</para></listitem>
-            
-            <listitem><para><emphasis>Ad-hoc</emphasis>, where you install,
-                upgrade and uninstall packages via the <command>nix-env</command>
-                command.  This style allows mixing packages from different Nixpkgs
-                versions.  It’s the only choice for non-root
-                users.</para></listitem>
-            
-        </itemizedlist>
-        
-    </para>
-    
-    <xi:include href="declarative_packages.xml" />   
-    <xi:include href="ad_hoc_packages.xml" />
-    
-    
-    
-</chapter>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/user-mgmt.xml b/nixos/doc/manual/configuration/user-mgmt.xml
new file mode 100644
index 000000000000..0fc53af89a2e
--- /dev/null
+++ b/nixos/doc/manual/configuration/user-mgmt.xml
@@ -0,0 +1,95 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-user-management">
+    
+    <title>User Management</title>
+    
+    <para>NixOS supports both declarative and imperative styles of user
+        management.  In the declarative style, users are specified in
+        <filename>configuration.nix</filename>.  For instance, the following
+        states that a user account named <literal>alice</literal> shall exist:
+        
+        <programlisting>
+users.extraUsers.alice =
+  { createHome = true;
+    home = "/home/alice";
+    description = "Alice Foobar";
+    extraGroups = [ "wheel" "networkmanager" ];
+    useDefaultShell = true;
+    openssh.authorizedKeys.keys = [ "ssh-dss AAAAB3Nza... alice@foobar" ];
+  };
+</programlisting>
+        
+        Note that <literal>alice</literal> is a member of the
+        <literal>wheel</literal> and <literal>networkmanager</literal> groups,
+        which allows her to use <command>sudo</command> to execute commands as
+        <literal>root</literal> and to configure the network, respectively.
+        Also note the SSH public key that allows remote logins with the
+        corresponding private key. Users created in this way do not have a
+        password by default, so they cannot log in via mechanisms that require
+        a password. However, you can use the <command>passwd</command> program
+        to set a password, which is retained across invocations of
+        <command>nixos-rebuild</command>.</para>
+    
+    <para>If you set users.mutableUsers to false, then the contents of /etc/passwd
+        and /etc/group will be congruent to your NixOS configuration. For instance,
+        if you remove a user from users.extraUsers and run nixos-rebuild, the user
+        account will cease to exist. Also, imperative commands for managing users
+        and groups, such as useradd, are no longer available.</para>
+    
+    <para>A user ID (uid) is assigned automatically.  You can also specify
+        a uid manually by adding
+        
+        <programlisting>
+    uid = 1000;
+</programlisting>
+        
+        to the user specification.</para>
+    
+    <para>Groups can be specified similarly.  The following states that a
+        group named <literal>students</literal> shall exist:
+        
+        <programlisting>
+users.extraGroups.students.gid = 1000;
+</programlisting>
+        
+        As with users, the group ID (gid) is optional and will be assigned
+        automatically if it’s missing.</para>
+    
+    <warning><para>Currently declarative user management is not perfect:
+        <command>nixos-rebuild</command> does not know how to realise certain
+        configuration changes.  This includes removing a user or group, and
+        removing group membership from a user.</para></warning>
+    
+    <para>In the imperative style, users and groups are managed by
+        commands such as <command>useradd</command>,
+        <command>groupmod</command> and so on.  For instance, to create a user
+        account named <literal>alice</literal>:
+        
+        <screen>
+$ useradd -m alice</screen>
+        
+        The flag <option>-m</option> causes the creation of a home directory
+        for the new user, which is generally what you want.  The user does not
+        have an initial password and therefore cannot log in.  A password can
+        be set using the <command>passwd</command> utility:
+        
+        <screen>
+$ passwd alice
+Enter new UNIX password: ***
+Retype new UNIX password: ***
+</screen>
+        
+        A user can be deleted using <command>userdel</command>:
+        
+        <screen>
+$ userdel -r alice</screen>
+        
+        The flag <option>-r</option> deletes the user’s home directory.
+        Accounts can be modified using <command>usermod</command>.  Unix
+        groups can be managed using <command>groupadd</command>,
+        <command>groupmod</command> and <command>groupdel</command>.</para>
+    
+</chapter>
diff --git a/nixos/doc/manual/configuration/user_mgmt.xml b/nixos/doc/manual/configuration/user_mgmt.xml
deleted file mode 100644
index 0fc53af89a2e..000000000000
--- a/nixos/doc/manual/configuration/user_mgmt.xml
+++ /dev/null
@@ -1,95 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-user-management">
-    
-    <title>User Management</title>
-    
-    <para>NixOS supports both declarative and imperative styles of user
-        management.  In the declarative style, users are specified in
-        <filename>configuration.nix</filename>.  For instance, the following
-        states that a user account named <literal>alice</literal> shall exist:
-        
-        <programlisting>
-users.extraUsers.alice =
-  { createHome = true;
-    home = "/home/alice";
-    description = "Alice Foobar";
-    extraGroups = [ "wheel" "networkmanager" ];
-    useDefaultShell = true;
-    openssh.authorizedKeys.keys = [ "ssh-dss AAAAB3Nza... alice@foobar" ];
-  };
-</programlisting>
-        
-        Note that <literal>alice</literal> is a member of the
-        <literal>wheel</literal> and <literal>networkmanager</literal> groups,
-        which allows her to use <command>sudo</command> to execute commands as
-        <literal>root</literal> and to configure the network, respectively.
-        Also note the SSH public key that allows remote logins with the
-        corresponding private key. Users created in this way do not have a
-        password by default, so they cannot log in via mechanisms that require
-        a password. However, you can use the <command>passwd</command> program
-        to set a password, which is retained across invocations of
-        <command>nixos-rebuild</command>.</para>
-    
-    <para>If you set users.mutableUsers to false, then the contents of /etc/passwd
-        and /etc/group will be congruent to your NixOS configuration. For instance,
-        if you remove a user from users.extraUsers and run nixos-rebuild, the user
-        account will cease to exist. Also, imperative commands for managing users
-        and groups, such as useradd, are no longer available.</para>
-    
-    <para>A user ID (uid) is assigned automatically.  You can also specify
-        a uid manually by adding
-        
-        <programlisting>
-    uid = 1000;
-</programlisting>
-        
-        to the user specification.</para>
-    
-    <para>Groups can be specified similarly.  The following states that a
-        group named <literal>students</literal> shall exist:
-        
-        <programlisting>
-users.extraGroups.students.gid = 1000;
-</programlisting>
-        
-        As with users, the group ID (gid) is optional and will be assigned
-        automatically if it’s missing.</para>
-    
-    <warning><para>Currently declarative user management is not perfect:
-        <command>nixos-rebuild</command> does not know how to realise certain
-        configuration changes.  This includes removing a user or group, and
-        removing group membership from a user.</para></warning>
-    
-    <para>In the imperative style, users and groups are managed by
-        commands such as <command>useradd</command>,
-        <command>groupmod</command> and so on.  For instance, to create a user
-        account named <literal>alice</literal>:
-        
-        <screen>
-$ useradd -m alice</screen>
-        
-        The flag <option>-m</option> causes the creation of a home directory
-        for the new user, which is generally what you want.  The user does not
-        have an initial password and therefore cannot log in.  A password can
-        be set using the <command>passwd</command> utility:
-        
-        <screen>
-$ passwd alice
-Enter new UNIX password: ***
-Retype new UNIX password: ***
-</screen>
-        
-        A user can be deleted using <command>userdel</command>:
-        
-        <screen>
-$ userdel -r alice</screen>
-        
-        The flag <option>-r</option> deletes the user’s home directory.
-        Accounts can be modified using <command>usermod</command>.  Unix
-        groups can be managed using <command>groupadd</command>,
-        <command>groupmod</command> and <command>groupdel</command>.</para>
-    
-</chapter>
diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
new file mode 100644
index 000000000000..b2763df80bd2
--- /dev/null
+++ b/nixos/doc/manual/configuration/x-windows.xml
@@ -0,0 +1,94 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-x11">
+    
+    <title>X Window System</title>
+    
+    <para>The X Window System (X11) provides the basis of NixOS’ graphical
+        user interface.  It can be enabled as follows:
+        <programlisting>
+services.xserver.enable = true;
+</programlisting>
+        The X server will automatically detect and use the appropriate video
+        driver from a set of X.org drivers (such as <literal>vesa</literal>
+        and <literal>intel</literal>).  You can also specify a driver
+        manually, e.g.
+        <programlisting>
+services.xserver.videoDrivers = [ "r128" ];
+</programlisting>
+        to enable X.org’s <literal>xf86-video-r128</literal> driver.</para>
+    
+    <para>You also need to enable at least one desktop or window manager.
+        Otherwise, you can only log into a plain undecorated
+        <command>xterm</command> window.  Thus you should pick one or more of
+        the following lines:
+        <programlisting>
+services.xserver.desktopManager.kde4.enable = true;
+services.xserver.desktopManager.xfce.enable = true;
+services.xserver.windowManager.xmonad.enable = true;
+services.xserver.windowManager.twm.enable = true;
+services.xserver.windowManager.icewm.enable = true;
+</programlisting>
+    </para>
+    
+    <para>NixOS’s default <emphasis>display manager</emphasis> (the
+        program that provides a graphical login prompt and manages the X
+        server) is SLiM.  You can select KDE’s <command>kdm</command> instead:
+        <programlisting>
+services.xserver.displayManager.kdm.enable = true;
+</programlisting>
+    </para>
+    
+    <para>The X server is started automatically at boot time.  If you
+        don’t want this to happen, you can set:
+        <programlisting>
+services.xserver.autorun = false;
+</programlisting>
+        The X server can then be started manually:
+        <screen>
+$ systemctl start display-manager.service
+</screen>
+    </para>
+    
+    
+    <simplesect><title>NVIDIA graphics cards</title>
+        
+        <para>NVIDIA provides a proprietary driver for its graphics cards that
+            has better 3D performance than the X.org drivers.  It is not enabled
+            by default because it’s not free software.  You can enable it as follows:
+            <programlisting>
+services.xserver.videoDrivers = [ "nvidia" ];
+</programlisting>
+            You may need to reboot after enabling this driver to prevent a clash
+            with other kernel modules.</para>
+        
+        <para>On 64-bit systems, if you want full acceleration for 32-bit
+            programs such as Wine, you should also set the following:
+            <programlisting>
+services.xserver.driSupport32Bit = true;
+</programlisting>
+        </para>
+        
+    </simplesect>
+    
+    
+    <simplesect><title>Touchpads</title>
+        
+        <para>Support for Synaptics touchpads (found in many laptops such as
+            the Dell Latitude series) can be enabled as follows:
+            <programlisting>
+services.xserver.synaptics.enable = true;
+</programlisting>
+            The driver has many options (see <xref linkend="ch-options"/>).  For
+            instance, the following enables two-finger scrolling:
+            <programlisting>
+services.xserver.synaptics.twoFingerScroll = true;
+</programlisting>
+        </para>
+        
+    </simplesect>
+    
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/x_windows.xml b/nixos/doc/manual/configuration/x_windows.xml
deleted file mode 100644
index b2763df80bd2..000000000000
--- a/nixos/doc/manual/configuration/x_windows.xml
+++ /dev/null
@@ -1,94 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-x11">
-    
-    <title>X Window System</title>
-    
-    <para>The X Window System (X11) provides the basis of NixOS’ graphical
-        user interface.  It can be enabled as follows:
-        <programlisting>
-services.xserver.enable = true;
-</programlisting>
-        The X server will automatically detect and use the appropriate video
-        driver from a set of X.org drivers (such as <literal>vesa</literal>
-        and <literal>intel</literal>).  You can also specify a driver
-        manually, e.g.
-        <programlisting>
-services.xserver.videoDrivers = [ "r128" ];
-</programlisting>
-        to enable X.org’s <literal>xf86-video-r128</literal> driver.</para>
-    
-    <para>You also need to enable at least one desktop or window manager.
-        Otherwise, you can only log into a plain undecorated
-        <command>xterm</command> window.  Thus you should pick one or more of
-        the following lines:
-        <programlisting>
-services.xserver.desktopManager.kde4.enable = true;
-services.xserver.desktopManager.xfce.enable = true;
-services.xserver.windowManager.xmonad.enable = true;
-services.xserver.windowManager.twm.enable = true;
-services.xserver.windowManager.icewm.enable = true;
-</programlisting>
-    </para>
-    
-    <para>NixOS’s default <emphasis>display manager</emphasis> (the
-        program that provides a graphical login prompt and manages the X
-        server) is SLiM.  You can select KDE’s <command>kdm</command> instead:
-        <programlisting>
-services.xserver.displayManager.kdm.enable = true;
-</programlisting>
-    </para>
-    
-    <para>The X server is started automatically at boot time.  If you
-        don’t want this to happen, you can set:
-        <programlisting>
-services.xserver.autorun = false;
-</programlisting>
-        The X server can then be started manually:
-        <screen>
-$ systemctl start display-manager.service
-</screen>
-    </para>
-    
-    
-    <simplesect><title>NVIDIA graphics cards</title>
-        
-        <para>NVIDIA provides a proprietary driver for its graphics cards that
-            has better 3D performance than the X.org drivers.  It is not enabled
-            by default because it’s not free software.  You can enable it as follows:
-            <programlisting>
-services.xserver.videoDrivers = [ "nvidia" ];
-</programlisting>
-            You may need to reboot after enabling this driver to prevent a clash
-            with other kernel modules.</para>
-        
-        <para>On 64-bit systems, if you want full acceleration for 32-bit
-            programs such as Wine, you should also set the following:
-            <programlisting>
-services.xserver.driSupport32Bit = true;
-</programlisting>
-        </para>
-        
-    </simplesect>
-    
-    
-    <simplesect><title>Touchpads</title>
-        
-        <para>Support for Synaptics touchpads (found in many laptops such as
-            the Dell Latitude series) can be enabled as follows:
-            <programlisting>
-services.xserver.synaptics.enable = true;
-</programlisting>
-            The driver has many options (see <xref linkend="ch-options"/>).  For
-            instance, the following enables two-finger scrolling:
-            <programlisting>
-services.xserver.synaptics.twoFingerScroll = true;
-</programlisting>
-        </para>
-        
-    </simplesect>
-    
-    
-</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/installation/changing-config.xml b/nixos/doc/manual/installation/changing-config.xml
new file mode 100644
index 000000000000..abe9c308c549
--- /dev/null
+++ b/nixos/doc/manual/installation/changing-config.xml
@@ -0,0 +1,90 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    version="5.0"
+    xml:id="sec-changing-config">
+    
+    <title>Changing the Configuration</title>
+    
+    <para>The file <filename>/etc/nixos/configuration.nix</filename>
+        contains the current configuration of your machine.  Whenever you’ve
+        changed something to that file, you should do
+        
+        <screen>
+$ nixos-rebuild switch</screen>
+        
+        to build the new configuration, make it the default configuration for
+        booting, and try to realise the configuration in the running system
+        (e.g., by restarting system services).</para>
+    
+    <warning><para>These commands must be executed as root, so you should
+        either run them from a root shell or by prefixing them with
+        <literal>sudo -i</literal>.</para></warning>
+    
+    <para>You can also do
+        
+        <screen>
+$ nixos-rebuild test</screen>
+        
+        to build the configuration and switch the running system to it, but
+        without making it the boot default.  So if (say) the configuration
+        locks up your machine, you can just reboot to get back to a working
+        configuration.</para>
+    
+    <para>There is also
+        
+        <screen>
+$ nixos-rebuild boot</screen>
+        
+        to build the configuration and make it the boot default, but not
+        switch to it now (so it will only take effect after the next
+        reboot).</para>
+    
+    <para>You can make your configuration show up in a different submenu
+        of the GRUB 2 boot screen by giving it a different <emphasis>profile
+            name</emphasis>, e.g.
+        
+        <screen>
+$ nixos-rebuild switch -p test </screen>
+        
+        which causes the new configuration (and previous ones created using
+        <literal>-p test</literal>) to show up in the GRUB submenu “NixOS -
+        Profile 'test'”.  This can be useful to separate test configurations
+        from “stable” configurations.</para>
+    
+    <para>Finally, you can do
+        
+        <screen>
+$ nixos-rebuild build</screen>
+        
+        to build the configuration but nothing more.  This is useful to see
+        whether everything compiles cleanly.</para>
+    
+    <para>If you have a machine that supports hardware virtualisation, you
+        can also test the new configuration in a sandbox by building and
+        running a QEMU <emphasis>virtual machine</emphasis> that contains the
+        desired configuration.  Just do
+        
+        <screen>
+$ nixos-rebuild build-vm
+$ ./result/bin/run-*-vm
+</screen>
+        
+        The VM does not have any data from your host system, so your existing
+        user accounts and home directories will not be available.  You can
+        forward ports on the host to the guest.  For instance, the following
+        will forward host port 2222 to guest port 22 (SSH):
+        
+        <screen>
+$ QEMU_NET_OPTS="hostfwd=tcp::2222-:22" ./result/bin/run-*-vm
+</screen>
+        
+        allowing you to log in via SSH (assuming you have set the appropriate
+        passwords or SSH authorized keys):
+        
+        <screen>
+$ ssh -p 2222 localhost
+</screen>
+        
+    </para>
+    
+</chapter>
diff --git a/nixos/doc/manual/installation/changing_config.xml b/nixos/doc/manual/installation/changing_config.xml
deleted file mode 100644
index a5f23f2600e1..000000000000
--- a/nixos/doc/manual/installation/changing_config.xml
+++ /dev/null
@@ -1,90 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    version="5.0"
-    xml:id="sec-changing-config">
-    
-    <title>Changing the configuration</title>
-    
-    <para>The file <filename>/etc/nixos/configuration.nix</filename>
-        contains the current configuration of your machine.  Whenever you’ve
-        changed something to that file, you should do
-        
-        <screen>
-$ nixos-rebuild switch</screen>
-        
-        to build the new configuration, make it the default configuration for
-        booting, and try to realise the configuration in the running system
-        (e.g., by restarting system services).</para>
-    
-    <warning><para>These commands must be executed as root, so you should
-        either run them from a root shell or by prefixing them with
-        <literal>sudo -i</literal>.</para></warning>
-    
-    <para>You can also do
-        
-        <screen>
-$ nixos-rebuild test</screen>
-        
-        to build the configuration and switch the running system to it, but
-        without making it the boot default.  So if (say) the configuration
-        locks up your machine, you can just reboot to get back to a working
-        configuration.</para>
-    
-    <para>There is also
-        
-        <screen>
-$ nixos-rebuild boot</screen>
-        
-        to build the configuration and make it the boot default, but not
-        switch to it now (so it will only take effect after the next
-        reboot).</para>
-    
-    <para>You can make your configuration show up in a different submenu
-        of the GRUB 2 boot screen by giving it a different <emphasis>profile
-            name</emphasis>, e.g.
-        
-        <screen>
-$ nixos-rebuild switch -p test </screen>
-        
-        which causes the new configuration (and previous ones created using
-        <literal>-p test</literal>) to show up in the GRUB submenu “NixOS -
-        Profile 'test'”.  This can be useful to separate test configurations
-        from “stable” configurations.</para>
-    
-    <para>Finally, you can do
-        
-        <screen>
-$ nixos-rebuild build</screen>
-        
-        to build the configuration but nothing more.  This is useful to see
-        whether everything compiles cleanly.</para>
-    
-    <para>If you have a machine that supports hardware virtualisation, you
-        can also test the new configuration in a sandbox by building and
-        running a QEMU <emphasis>virtual machine</emphasis> that contains the
-        desired configuration.  Just do
-        
-        <screen>
-$ nixos-rebuild build-vm
-$ ./result/bin/run-*-vm
-</screen>
-        
-        The VM does not have any data from your host system, so your existing
-        user accounts and home directories will not be available.  You can
-        forward ports on the host to the guest.  For instance, the following
-        will forward host port 2222 to guest port 22 (SSH):
-        
-        <screen>
-$ QEMU_NET_OPTS="hostfwd=tcp::2222-:22" ./result/bin/run-*-vm
-</screen>
-        
-        allowing you to log in via SSH (assuming you have set the appropriate
-        passwords or SSH authorized keys):
-        
-        <screen>
-$ ssh -p 2222 localhost
-</screen>
-        
-    </para>
-    
-</chapter>
\ No newline at end of file
diff --git a/nixos/doc/manual/installation/installation.xml b/nixos/doc/manual/installation/installation.xml
index 9087c22a7f83..9742e125e087 100644
--- a/nixos/doc/manual/installation/installation.xml
+++ b/nixos/doc/manual/installation/installation.xml
@@ -12,6 +12,6 @@
   
   <xi:include href="obtaining.xml" />
   <xi:include href="installing.xml" />
-  <xi:include href="changing_config.xml" />
+  <xi:include href="changing-config.xml" />
   <xi:include href="upgrading.xml" />
 </part>
diff --git a/nixos/doc/manual/installation/installing-UEFI.xml b/nixos/doc/manual/installation/installing-UEFI.xml
new file mode 100644
index 000000000000..de90291cec98
--- /dev/null
+++ b/nixos/doc/manual/installation/installing-UEFI.xml
@@ -0,0 +1,51 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-uefi-installation">
+    
+    <title>UEFI Installation</title>
+    
+    <para>NixOS can also be installed on UEFI systems.  The procedure
+        is by and large the same as a BIOS installation, with the following
+        changes:
+        
+        <itemizedlist>
+            <listitem>
+                <para>You should boot the live CD in UEFI mode (consult your
+                    specific hardware's documentation for instructions). You may find
+                    the <link
+                        xlink:href="http://www.rodsbooks.com/refind">rEFInd
+                        boot manager</link> useful.</para>
+            </listitem>
+            <listitem>
+                <para>Instead of <command>fdisk</command>, you should use
+                    <command>gdisk</command> to partition your disks. You will need to
+                    have a separate partition for <filename>/boot</filename> with
+                    partition code EF00, and it should be formatted as a
+                    <literal>vfat</literal> filesystem.</para>
+            </listitem>
+            <listitem>
+                <para>You must set <option>boot.loader.gummiboot.enable</option> to
+                    <literal>true</literal>. <command>nixos-generate-config</command>
+                    should do this automatically for new configurations when booted in
+                    UEFI mode.</para>
+            </listitem>
+            <listitem>
+                <para>After having mounted your installation partition to
+                    <code>/mnt</code>, you must mount the <code>boot</code> partition
+                    to <code>/mnt/boot</code>.</para>
+            </listitem>
+            <listitem>
+                <para>You may want to look at the options starting with
+                    <option>boot.loader.efi</option> and <option>boot.loader.gummiboot</option>
+                    as well.</para>
+            </listitem>
+            <listitem>
+                <para>To see console messages during early boot, add <literal>"fbcon"</literal>
+                    to your <option>boot.initrd.kernelModules</option>.</para>
+            </listitem>
+        </itemizedlist>
+    </para>
+    
+</section>
diff --git a/nixos/doc/manual/installation/installing-USB.xml b/nixos/doc/manual/installation/installing-USB.xml
new file mode 100644
index 000000000000..99cfe081efed
--- /dev/null
+++ b/nixos/doc/manual/installation/installing-USB.xml
@@ -0,0 +1,29 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-booting-from-usb">
+    
+    <title>Booting from a USB stick</title>
+    
+    <para>For systems without CD drive, the NixOS livecd can be booted from
+        a usb stick. For non-UEFI installations,
+        <link xlink:href="http://unetbootin.sourceforge.net/">unetbootin</link>
+        will work. For UEFI installations, you should mount the ISO, copy its contents
+        verbatim to your drive, then either:
+        
+        <itemizedlist>
+            <listitem>
+                <para>Change the label of the disk partition to the label of the ISO
+                    (visible with the blkid command), or</para>
+            </listitem>
+            <listitem>
+                <para>Edit <filename>loader/entries/nixos-livecd.conf</filename> on the drive
+                    and change the <literal>root=</literal> field in the <literal>options</literal>
+                    line to point to your drive (see the documentation on <literal>root=</literal>
+                    in <link xlink:href="https://www.kernel.org/doc/Documentation/kernel-parameters.txt">
+                        the kernel documentation</link> for more details).</para>
+            </listitem>
+        </itemizedlist>
+    </para>
+</section>
diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 5a08379334c2..6842c7902c37 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -258,7 +258,7 @@ $ reboot</screen>
 }</screen>
 </example>
 
-<xi:include href="installing_UEFI.xml" />
-<xi:include href="installing_USB.xml" />
+<xi:include href="installing-UEFI.xml" />
+<xi:include href="installing-USB.xml" />
 
 </chapter>
diff --git a/nixos/doc/manual/installation/installing_UEFI.xml b/nixos/doc/manual/installation/installing_UEFI.xml
deleted file mode 100644
index de90291cec98..000000000000
--- a/nixos/doc/manual/installation/installing_UEFI.xml
+++ /dev/null
@@ -1,51 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-uefi-installation">
-    
-    <title>UEFI Installation</title>
-    
-    <para>NixOS can also be installed on UEFI systems.  The procedure
-        is by and large the same as a BIOS installation, with the following
-        changes:
-        
-        <itemizedlist>
-            <listitem>
-                <para>You should boot the live CD in UEFI mode (consult your
-                    specific hardware's documentation for instructions). You may find
-                    the <link
-                        xlink:href="http://www.rodsbooks.com/refind">rEFInd
-                        boot manager</link> useful.</para>
-            </listitem>
-            <listitem>
-                <para>Instead of <command>fdisk</command>, you should use
-                    <command>gdisk</command> to partition your disks. You will need to
-                    have a separate partition for <filename>/boot</filename> with
-                    partition code EF00, and it should be formatted as a
-                    <literal>vfat</literal> filesystem.</para>
-            </listitem>
-            <listitem>
-                <para>You must set <option>boot.loader.gummiboot.enable</option> to
-                    <literal>true</literal>. <command>nixos-generate-config</command>
-                    should do this automatically for new configurations when booted in
-                    UEFI mode.</para>
-            </listitem>
-            <listitem>
-                <para>After having mounted your installation partition to
-                    <code>/mnt</code>, you must mount the <code>boot</code> partition
-                    to <code>/mnt/boot</code>.</para>
-            </listitem>
-            <listitem>
-                <para>You may want to look at the options starting with
-                    <option>boot.loader.efi</option> and <option>boot.loader.gummiboot</option>
-                    as well.</para>
-            </listitem>
-            <listitem>
-                <para>To see console messages during early boot, add <literal>"fbcon"</literal>
-                    to your <option>boot.initrd.kernelModules</option>.</para>
-            </listitem>
-        </itemizedlist>
-    </para>
-    
-</section>
diff --git a/nixos/doc/manual/installation/installing_USB.xml b/nixos/doc/manual/installation/installing_USB.xml
deleted file mode 100644
index 99cfe081efed..000000000000
--- a/nixos/doc/manual/installation/installing_USB.xml
+++ /dev/null
@@ -1,29 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-    xmlns:xlink="http://www.w3.org/1999/xlink"
-    xmlns:xi="http://www.w3.org/2001/XInclude"
-    version="5.0"
-    xml:id="sec-booting-from-usb">
-    
-    <title>Booting from a USB stick</title>
-    
-    <para>For systems without CD drive, the NixOS livecd can be booted from
-        a usb stick. For non-UEFI installations,
-        <link xlink:href="http://unetbootin.sourceforge.net/">unetbootin</link>
-        will work. For UEFI installations, you should mount the ISO, copy its contents
-        verbatim to your drive, then either:
-        
-        <itemizedlist>
-            <listitem>
-                <para>Change the label of the disk partition to the label of the ISO
-                    (visible with the blkid command), or</para>
-            </listitem>
-            <listitem>
-                <para>Edit <filename>loader/entries/nixos-livecd.conf</filename> on the drive
-                    and change the <literal>root=</literal> field in the <literal>options</literal>
-                    line to point to your drive (see the documentation on <literal>root=</literal>
-                    in <link xlink:href="https://www.kernel.org/doc/Documentation/kernel-parameters.txt">
-                        the kernel documentation</link> for more details).</para>
-            </listitem>
-        </itemizedlist>
-    </para>
-</section>
