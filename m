From: "Mikey Ariel" <mariel@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Re-chunking installation and configuration chapters
Date: Sun, 24 Aug 2014 17:20:09 +0000
Message-ID: <3767.patch.b080313720fa@nixpkgs.nixlore.dev>
In-Reply-To: <3767@nixpkgs.nixlore.dev>
References: <3767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3767/commits/b080313720fafddd66e2bd4f7030b0493e14d7f2
X-GitHub-Login: thatdocslady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration.xml            | 1563 -----------------
 .../doc/manual/configuration/abstractions.xml |  166 ++
 .../configuration/ad_hoc_network_config.xml   |   24 +
 .../manual/configuration/ad_hoc_packages.xml  |   63 +
 .../configuration/adding_custom_packages.xml  |   84 +
 .../doc/manual/configuration/config_file.xml  |  215 +++
 .../manual/configuration/config_syntax.xml    |   27 +
 .../manual/configuration/configuration.xml    |   28 +
 .../configuration/customizing_packages.xml    |   92 +
 .../configuration/declarative_packages.xml    |   43 +
 .../doc/manual/configuration/file_systems.xml |   75 +
 nixos/doc/manual/configuration/firewall.xml   |   38 +
 .../doc/manual/configuration/ipv4_config.xml  |   47 +
 .../doc/manual/configuration/ipv6_config.xml  |   20 +
 .../doc/manual/configuration/linux_kernel.xml |   69 +
 nixos/doc/manual/configuration/modularity.xml |  143 ++
 .../manual/configuration/network_manager.xml  |   27 +
 nixos/doc/manual/configuration/networking.xml |   34 +
 .../doc/manual/configuration/package_mgmt.xml |   36 +
 nixos/doc/manual/configuration/ssh.xml        |   32 +
 nixos/doc/manual/configuration/summary.xml    |  191 ++
 nixos/doc/manual/configuration/user_mgmt.xml  |   95 +
 nixos/doc/manual/configuration/wireless.xml   |   42 +
 nixos/doc/manual/configuration/x_windows.xml  |   94 +
 nixos/doc/manual/installation.xml             |  570 ------
 .../manual/installation/changing_config.xml   |   90 +
 .../doc/manual/installation/installation.xml  |   17 +
 nixos/doc/manual/installation/installing.xml  |  264 +++
 .../manual/installation/installing_UEFI.xml   |   51 +
 .../manual/installation/installing_USB.xml    |   29 +
 nixos/doc/manual/installation/obtaining.xml   |   44 +
 nixos/doc/manual/installation/upgrading.xml   |   90 +
 nixos/doc/manual/manual.xml                   |   14 +-
 33 files changed, 2276 insertions(+), 2141 deletions(-)
 delete mode 100644 nixos/doc/manual/configuration.xml
 create mode 100644 nixos/doc/manual/configuration/abstractions.xml
 create mode 100644 nixos/doc/manual/configuration/ad_hoc_network_config.xml
 create mode 100644 nixos/doc/manual/configuration/ad_hoc_packages.xml
 create mode 100644 nixos/doc/manual/configuration/adding_custom_packages.xml
 create mode 100644 nixos/doc/manual/configuration/config_file.xml
 create mode 100644 nixos/doc/manual/configuration/config_syntax.xml
 create mode 100644 nixos/doc/manual/configuration/configuration.xml
 create mode 100644 nixos/doc/manual/configuration/customizing_packages.xml
 create mode 100644 nixos/doc/manual/configuration/declarative_packages.xml
 create mode 100644 nixos/doc/manual/configuration/file_systems.xml
 create mode 100644 nixos/doc/manual/configuration/firewall.xml
 create mode 100644 nixos/doc/manual/configuration/ipv4_config.xml
 create mode 100644 nixos/doc/manual/configuration/ipv6_config.xml
 create mode 100644 nixos/doc/manual/configuration/linux_kernel.xml
 create mode 100644 nixos/doc/manual/configuration/modularity.xml
 create mode 100644 nixos/doc/manual/configuration/network_manager.xml
 create mode 100644 nixos/doc/manual/configuration/networking.xml
 create mode 100644 nixos/doc/manual/configuration/package_mgmt.xml
 create mode 100644 nixos/doc/manual/configuration/ssh.xml
 create mode 100644 nixos/doc/manual/configuration/summary.xml
 create mode 100644 nixos/doc/manual/configuration/user_mgmt.xml
 create mode 100644 nixos/doc/manual/configuration/wireless.xml
 create mode 100644 nixos/doc/manual/configuration/x_windows.xml
 delete mode 100644 nixos/doc/manual/installation.xml
 create mode 100644 nixos/doc/manual/installation/changing_config.xml
 create mode 100644 nixos/doc/manual/installation/installation.xml
 create mode 100644 nixos/doc/manual/installation/installing.xml
 create mode 100644 nixos/doc/manual/installation/installing_UEFI.xml
 create mode 100644 nixos/doc/manual/installation/installing_USB.xml
 create mode 100644 nixos/doc/manual/installation/obtaining.xml
 create mode 100644 nixos/doc/manual/installation/upgrading.xml

diff --git a/nixos/doc/manual/configuration.xml b/nixos/doc/manual/configuration.xml
deleted file mode 100644
index 64372f3bbf14..000000000000
--- a/nixos/doc/manual/configuration.xml
+++ /dev/null
@@ -1,1563 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="ch-configuration">
-
-<title>Configuring NixOS</title>
-
-<para>This chapter describes how to configure various aspects of a
-NixOS machine through the configuration file
-<filename>/etc/nixos/configuration.nix</filename>.  As described in
-<xref linkend="sec-changing-config" />, changes to this file only take
-effect after you run <command>nixos-rebuild</command>.</para>
-
-
-<!--===============================================================-->
-
-<section xml:id="sec-configuration-syntax"><title>Configuration syntax</title>
-
-<section><title>The basics</title>
-
-<para>The NixOS configuration file
-<filename>/etc/nixos/configuration.nix</filename> is actually a
-<emphasis>Nix expression</emphasis>, which is the Nix package
-manager’s purely functional language for describing how to build
-packages and configurations.  This means you have all the expressive
-power of that language at your disposal, including the ability to
-abstract over common patterns, which is very useful when managing
-complex systems.  The syntax and semantics of the Nix language are
-fully described in the <link
-xlink:href="http://nixos.org/nix/manual/#chap-writing-nix-expressions">Nix
-manual</link>, but here we give a short overview of the most important
-constructs useful in NixOS configuration files.</para>
-
-<para>The NixOS configuration file generally looks like this:
-
-<programlisting>
-{ config, pkgs, ... }:
-
-{ <replaceable>option definitions</replaceable>
-}
-</programlisting>
-
-The first line (<literal>{ config, pkgs, ... }:</literal>) denotes
-that this is actually a function that takes at least the two arguments
- <varname>config</varname> and <varname>pkgs</varname>.  (These are
-explained later.)  The function returns a <emphasis>set</emphasis> of
-option definitions (<literal>{ <replaceable>...</replaceable> }</literal>).  These definitions have the
-form <literal><replaceable>name</replaceable> =
-<replaceable>value</replaceable></literal>, where
-<replaceable>name</replaceable> is the name of an option and
-<replaceable>value</replaceable> is its value.  For example,
-
-<programlisting>
-{ config, pkgs, ... }:
-
-{ services.httpd.enable = true;
-  services.httpd.adminAddr = "alice@example.org";
-  services.httpd.documentRoot = "/webroot";
-}
-</programlisting>
-
-defines a configuration with three option definitions that together
-enable the Apache HTTP Server with <filename>/webroot</filename> as
-the document root.</para>
-
-<para>Sets can be nested, and in fact dots in option names are
-shorthand for defining a set containing another set.  For instance,
-<option>services.httpd.enable</option> defines a set named
-<varname>services</varname> that contains a set named
-<varname>httpd</varname>, which in turn contains an option definition
-named <varname>enable</varname> with value <literal>true</literal>.
-This means that the example above can also be written as:
-
-<programlisting>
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
-which may be more convenient if you have lots of option definitions
-that share the same prefix (such as
-<literal>services.httpd</literal>).</para>
-
-<para>NixOS checks your option definitions for correctness.  For
-instance, if you try to define an option that doesn’t exist (that is,
-doesn’t have a corresponding <emphasis>option declaration</emphasis>),
-<command>nixos-rebuild</command> will give an error like:
-<screen>
-The option `services.httpd.enabl' defined in `/etc/nixos/configuration.nix' does not exist.
-</screen>
-Likewise, values in option definitions must have a correct type.  For
-instance, <option>services.httpd.enable</option> must be a Boolean
-(<literal>true</literal> or <literal>false</literal>).  Trying to give
-it a value of another type, such as a string, will cause an error:
-<screen>
-The option value `services.httpd.enable' in `/etc/nixos/configuration.nix' is not a boolean.
-</screen>
-
-</para>
-
-<para>Options have various types of values.  The most important are:
-
-<variablelist>
-  <varlistentry>
-    <term>Strings</term>
-    <listitem>
-      <para>Strings are enclosed in double quotes, e.g.
-
-<programlisting>
-networking.hostName = "dexter";
-</programlisting>
-
-      Special characters can be escaped by prefixing them with a
-      backslash (e.g. <literal>\"</literal>).</para>
-
-      <para>Multi-line strings can be enclosed in <emphasis>double
-      single quotes</emphasis>, e.g.
-
-<programlisting>
-networking.extraHosts =
-  ''
-    127.0.0.2 other-localhost
-    10.0.0.1 server
-  '';
-</programlisting>
-
-      The main difference is that preceding whitespace is
-      automatically stripped from each line, and that characters like
-      <literal>"</literal> and <literal>\</literal> are not special
-      (making it more convenient for including things like shell
-      code).</para>
-    </listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term>Booleans</term>
-    <listitem>
-      <para>These can be <literal>true</literal> or
-      <literal>false</literal>, e.g.
-
-<programlisting>
-networking.firewall.enable = true;
-networking.firewall.allowPing = false;
-</programlisting>
-      </para>
-    </listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term>Integers</term>
-    <listitem>
-      <para>For example,
-
-<programlisting>
-boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 60;
-</programlisting>
-
-      (Note that here the attribute name
-      <literal>net.ipv4.tcp_keepalive_time</literal> is enclosed in
-      quotes to prevent it from being interpreted as a set named
-      <literal>net</literal> containing a set named
-      <literal>ipv4</literal>, and so on.  This is because it’s not a
-      NixOS option but the literal name of a Linux kernel
-      setting.)</para>
-    </listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term>Sets</term>
-    <listitem>
-      <para>Sets were introduced above.  They are name/value pairs
-      enclosed in braces, as in the option definition
-
-<programlisting>
-fileSystems."/boot" =
-  { device = "/dev/sda1";
-    fsType = "ext4";
-    options = "rw,data=ordered,relatime";
-  };
-</programlisting>
-      </para>
-    </listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term>Lists</term>
-    <listitem>
-      <para>The important thing to note about lists is that list
-      elements are separated by whitespace, like this:
-
-<programlisting>
-boot.kernelModules = [ "fuse" "kvm-intel" "coretemp" ];
-</programlisting>
-
-      List elements can be any other type, e.g. sets:
-
-<programlisting>
-swapDevices = [ { device = "/dev/disk/by-label/swap"; } ];
-</programlisting>
-      </para>
-    </listitem>
-  </varlistentry>
-
-  <varlistentry>
-    <term>Packages</term>
-    <listitem>
-      <para>Usually, the packages you need are already part of the Nix
-      Packages collection, which is a set that can be accessed through
-      the function argument <varname>pkgs</varname>.  Typical uses:
-
-<programlisting>
-environment.systemPackages =
-  [ pkgs.thunderbird
-    pkgs.emacs
-  ];
-
-postgresql.package = pkgs.postgresql90;
-</programlisting>
-
-      The latter option definition changes the default PostgreSQL
-      package used by NixOS’s PostgreSQL service to 9.0.  For more
-      information on packages, including how to add new ones, see
-      <xref linkend="sec-custom-packages"/>.</para>
-    </listitem>
-  </varlistentry>
-
-</variablelist>
-
-</para>
-
-</section>
-
-
-<section xml:id="sec-module-abstractions"><title>Abstractions</title>
-
-<para>If you find yourself repeating yourself over and over, it’s time
-to abstract.  Take, for instance, this Apache HTTP Server configuration:
-
-<programlisting>
-{
-  services.httpd.virtualHosts =
-    [ { hostName = "example.org";
-        documentRoot = "/webroot";
-        adminAddr = "alice@example.org";
-        enableUserDir = true;
-      }
-      { hostName = "example.org";
-        documentRoot = "/webroot";
-        adminAddr = "alice@example.org";
-        enableUserDir = true;
-        enableSSL = true;
-        sslServerCert = "/root/ssl-example-org.crt";
-        sslServerKey = "/root/ssl-example-org.key";
-      }
-    ];
-}
-</programlisting>
-
-It defines two virtual hosts with nearly identical configuration; the
-only difference is that the second one has SSL enabled.  To prevent
-this duplication, we can use a <literal>let</literal>:
-
-<programlisting>
-let
-  exampleOrgCommon =
-    { hostName = "example.org";
-      documentRoot = "/webroot";
-      adminAddr = "alice@example.org";
-      enableUserDir = true;
-    };
-in
-{
-  services.httpd.virtualHosts =
-    [ exampleOrgCommon
-      (exampleOrgCommon // {
-        enableSSL = true;
-        sslServerCert = "/root/ssl-example-org.crt";
-        sslServerKey = "/root/ssl-example-org.key";
-      })
-    ];
-}
-</programlisting>
-
-The <literal>let exampleOrgCommon =
-<replaceable>...</replaceable></literal> defines a variable named
-<literal>exampleOrgCommon</literal>.  The <literal>//</literal>
-operator merges two attribute sets, so the configuration of the second
-virtual host is the set <literal>exampleOrgCommon</literal> extended
-with the SSL options.</para>
-
-<para>You can write a <literal>let</literal> wherever an expression is
-allowed.  Thus, you also could have written:
-
-<programlisting>
-{
-  services.httpd.virtualHosts =
-    let exampleOrgCommon = <replaceable>...</replaceable>; in
-    [ exampleOrgCommon
-      (exampleOrgCommon // { <replaceable>...</replaceable> })
-    ];
-}
-</programlisting>
-
-but not <literal>{ let exampleOrgCommon =
-<replaceable>...</replaceable>; in <replaceable>...</replaceable>;
-}</literal> since attributes (as opposed to attribute values) are not
-expressions.</para>
-
-<para><emphasis>Functions</emphasis> provide another method of
-abstraction.  For instance, suppose that we want to generate lots of
-different virtual hosts, all with identical configuration except for
-the host name.  This can be done as follows:
-
-<programlisting>
-{
-  services.httpd.virtualHosts =
-    let
-      makeVirtualHost = name:
-        { hostName = name;
-          documentRoot = "/webroot";
-          adminAddr = "alice@example.org";
-        };
-    in
-      [ (makeVirtualHost "example.org")
-        (makeVirtualHost "example.com")
-        (makeVirtualHost "example.gov")
-        (makeVirtualHost "example.nl")
-      ];
-}
-</programlisting>
-
-Here, <varname>makeVirtualHost</varname> is a function that takes a
-single argument <literal>name</literal> and returns the configuration
-for a virtual host.  That function is then called for several names to
-produce the list of virtual host configurations.</para>
-
-<para>We can further improve on this by using the function
-<varname>map</varname>, which applies another function to every
-element in a list:
-
-<programlisting>
-{
-  services.httpd.virtualHosts =
-    let
-      makeVirtualHost = <replaceable>...</replaceable>;
-    in map makeVirtualHost
-      [ "example.org" "example.com" "example.gov" "example.nl" ];
-}
-</programlisting>
-
-(The function <literal>map</literal> is called a
-<emphasis>higher-order function</emphasis> because it takes another
-function as an argument.)</para>
-
-<para>What if you need more than one argument, for instance, if we
-want to use a different <literal>documentRoot</literal> for each
-virtual host?  Then we can make <varname>makeVirtualHost</varname> a
-function that takes a <emphasis>set</emphasis> as its argument, like this:
-
-<programlisting>
-{
-  services.httpd.virtualHosts =
-    let
-      makeVirtualHost = { name, root }:
-        { hostName = name;
-          documentRoot = root;
-          adminAddr = "alice@example.org";
-        };
-    in map makeVirtualHost
-      [ { name = "example.org"; root = "/sites/example.org"; }
-        { name = "example.com"; root = "/sites/example.com"; }
-        { name = "example.gov"; root = "/sites/example.gov"; }
-        { name = "example.nl"; root = "/sites/example.nl"; }
-      ];
-}
-</programlisting>
-
-But in this case (where every root is a subdirectory of
-<filename>/sites</filename> named after the virtual host), it would
-have been shorter to define <varname>makeVirtualHost</varname> as
-<programlisting>
-makeVirtualHost = name:
-  { hostName = name;
-    documentRoot = "/sites/${name}";
-    adminAddr = "alice@example.org";
-  };
-</programlisting>
-
-Here, the construct
-<literal>${<replaceable>...</replaceable>}</literal> allows the result
-of an expression to be spliced into a string.</para>
-
-</section>
-
-
-<section xml:id="sec-modularity"><title>Modularity</title>
-
-<para>The NixOS configuration mechanism is modular.  If your
-<filename>configuration.nix</filename> becomes too big, you can split
-it into multiple files.  Likewise, if you have multiple NixOS
-configurations (e.g. for different computers) with some commonality,
-you can move the common configuration into a shared file.</para>
-
-<para>Modules have exactly the same syntax as
-<filename>configuration.nix</filename>.  In fact,
-<filename>configuration.nix</filename> is itself a module.  You can
-use other modules by including them from
-<filename>configuration.nix</filename>, e.g.:
-
-<programlisting>
-{ config, pkgs, ... }:
-
-{ imports = [ ./vpn.nix ./kde.nix ];
-  services.httpd.enable = true;
-  environment.systemPackages = [ pkgs.emacs ];
-  <replaceable>...</replaceable>
-}
-</programlisting>
-
-Here, we include two modules from the same directory,
-<filename>vpn.nix</filename> and <filename>kde.nix</filename>.  The
-latter might look like this:
-
-<programlisting>
-{ config, pkgs, ... }:
-
-{ services.xserver.enable = true;
-  services.xserver.displayManager.kdm.enable = true;
-  services.xserver.desktopManager.kde4.enable = true;
-  environment.systemPackages = [ pkgs.kde4.kscreensaver ];
-}
-</programlisting>
-
-Note that both <filename>configuration.nix</filename> and
-<filename>kde.nix</filename> define the option
-<option>environment.systemPackages</option>.  When multiple modules
-define an option, NixOS will try to <emphasis>merge</emphasis> the
-definitions.  In the case of
-<option>environment.systemPackages</option>, that’s easy: the lists of
-packages can simply be concatenated.  The value in
-<filename>configuration.nix</filename> is merged last, so for
-list-type options, it will appear at the end of the merged list. If
-you want it to appear first, you can use <varname>mkBefore</varname>:
-
-<programlisting>
-boot.kernelModules = mkBefore [ "kvm-intel" ];
-</programlisting>
-
-This causes the <literal>kvm-intel</literal> kernel module to be
-loaded before any other kernel modules.</para>
-
-<para>For other types of options, a merge may not be possible. For
-instance, if two modules define
-<option>services.httpd.adminAddr</option>,
-<command>nixos-rebuild</command> will give an error:
-
-<screen>
-The unique option `services.httpd.adminAddr' is defined multiple times, in `/etc/nixos/httpd.nix' and `/etc/nixos/configuration.nix'.
-</screen>
-
-When that happens, it’s possible to force one definition take
-precedence over the others:
-
-<programlisting>
-services.httpd.adminAddr = pkgs.lib.mkForce "bob@example.org";
-</programlisting>
-
-</para>
-
-<para>When using multiple modules, you may need to access
-configuration values defined in other modules.  This is what the
-<varname>config</varname> function argument is for: it contains the
-complete, merged system configuration.  That is,
-<varname>config</varname> is the result of combining the
-configurations returned by every module<footnote><para>If you’re
-wondering how it’s possible that the (indirect)
-<emphasis>result</emphasis> of a function is passed as an
-<emphasis>input</emphasis> to that same function: that’s because Nix
-is a “lazy” language — it only computes values when they are needed.
-This works as long as no individual configuration value depends on
-itself.</para></footnote>.  For example, here is a module that adds
-some packages to <option>environment.systemPackages</option> only if
-<option>services.xserver.enable</option> is set to
-<literal>true</literal> somewhere else:
-
-<programlisting>
-{ config, pkgs, ... }:
-
-{ environment.systemPackages =
-    if config.services.xserver.enable then
-      [ pkgs.firefox
-        pkgs.thunderbird
-      ]
-    else
-      [ ];
-}
-</programlisting>
-
-</para>
-
-<para>With multiple modules, it may not be obvious what the final
-value of a configuration option is.  The command
-<option>nixos-option</option> allows you to find out:
-
-<screen>
-$ nixos-option services.xserver.enable
-true
-
-$ nixos-option boot.kernelModules
-[ "tun" "ipv6" "loop" <replaceable>...</replaceable> ]
-</screen>
-
-Interactive exploration of the configuration is possible using
-<command
-xlink:href="https://github.com/edolstra/nix-repl">nix-repl</command>,
-a read-eval-print loop for Nix expressions.  It’s not installed by
-default; run <literal>nix-env -i nix-repl</literal> to get it.  A
-typical use:
-
-<screen>
-$ nix-repl '&lt;nixos>'
-
-nix-repl> config.networking.hostName
-"mandark"
-
-nix-repl> map (x: x.hostName) config.services.httpd.virtualHosts
-[ "example.org" "example.gov" ]
-</screen>
-
-</para>
-
-</section>
-
-
-<section xml:id="sec-nix-syntax-summary"><title>Syntax summary</title>
-
-<para>Below is a summary of the most important syntactic constructs in
-the Nix expression language.  It’s not complete.  In particular, there
-are many other built-in functions.  See the <link
-xlink:href="http://nixos.org/nix/manual/#chap-writing-nix-expressions">Nix
-manual</link> for the rest.</para>
-
-<informaltable frame='none'>
-  <tgroup cols='2'>
-    <colspec colname='c1' rowsep='1' colsep='1' />
-    <colspec colname='c2' rowsep='1' />
-    <thead>
-      <row>
-        <entry>Example</entry>
-        <entry>Description</entry>
-      </row>
-    </thead>
-    <tbody>
-
-      <row>
-        <entry namest="c1" nameend="c2"><emphasis>Basic values</emphasis></entry>
-      </row>
-      <row>
-        <entry><literal>"Hello world"</literal></entry>
-        <entry>A string</entry>
-      </row>
-      <row>
-        <entry><literal>"${pkgs.bash}/bin/sh"</literal></entry>
-        <entry>A string containing an expression (expands to <literal>"/nix/store/<replaceable>hash</replaceable>-bash-<replaceable>version</replaceable>/bin/sh"</literal>)</entry>
-      </row>
-      <row>
-        <entry><literal>true</literal>, <literal>false</literal></entry>
-        <entry>Booleans</entry>
-      </row>
-      <row>
-        <entry><literal>123</literal></entry>
-        <entry>An integer</entry>
-      </row>
-      <row>
-        <entry><literal>./foo.png</literal></entry>
-        <entry>A path (relative to the containing Nix expression)</entry>
-      </row>
-
-      <row>
-        <entry namest="c1" nameend="c2"><emphasis>Compound values</emphasis></entry>
-      </row>
-      <row>
-        <entry><literal>{ x = 1; y = 2; }</literal></entry>
-        <entry>An set with attributes names <literal>x</literal> and <literal>y</literal></entry>
-      </row>
-      <row>
-        <entry><literal>{ foo.bar = 1; }</literal></entry>
-        <entry>A nested set, equivalent to <literal>{ foo = { bar = 1; }; }</literal></entry>
-      </row>
-      <row>
-        <entry><literal>rec { x = "bla"; y = x + "bar"; }</literal></entry>
-        <entry>A recursive set, equivalent to <literal>{ x = "foo"; y = "foobar"; }</literal></entry>
-      </row>
-      <row>
-        <entry><literal>[ "foo" "bar" ]</literal></entry>
-        <entry>A list with two elements</entry>
-      </row>
-
-      <row>
-        <entry namest="c1" nameend="c2"><emphasis>Operators</emphasis></entry>
-      </row>
-      <row>
-        <entry><literal>"foo" + "bar"</literal></entry>
-        <entry>String concatenation</entry>
-      </row>
-      <row>
-        <entry><literal>1 + 2</literal></entry>
-        <entry>Integer addition</entry>
-      </row>
-      <row>
-        <entry><literal>"foo" == "f" + "oo"</literal></entry>
-        <entry>Equality test (evaluates to <literal>true</literal>)</entry>
-      </row>
-      <row>
-        <entry><literal>"foo" != "bar"</literal></entry>
-        <entry>Inequality test (evaluates to <literal>true</literal>)</entry>
-      </row>
-      <row>
-        <entry><literal>!true</literal></entry>
-        <entry>Boolean negation</entry>
-      </row>
-      <row>
-        <entry><literal>{ x = 1; y = 2; }.x</literal></entry>
-        <entry>Attribute selection (evaluates to <literal>1</literal>)</entry>
-      </row>
-      <row>
-        <entry><literal>{ x = 1; y = 2; }.z or 3</literal></entry>
-        <entry>Attribute selection with default (evaluates to <literal>3</literal>)</entry>
-      </row>
-      <row>
-        <entry><literal>{ x = 1; y = 2; } // { z = 3; }</literal></entry>
-        <entry>Merge two sets (attributes in the right-hand set taking precedence)</entry>
-      </row>
-
-      <row>
-        <entry namest="c1" nameend="c2"><emphasis>Control structures</emphasis></entry>
-      </row>
-      <row>
-        <entry><literal>if 1 + 1 == 2 then "yes!" else "no!"</literal></entry>
-        <entry>Conditional expression</entry>
-      </row>
-      <row>
-        <entry><literal>assert 1 + 1 == 2; "yes!"</literal></entry>
-        <entry>Assertion check (evaluates to <literal>"yes!"</literal>)</entry>
-      </row>
-      <row>
-        <entry><literal>let x = "foo"; y = "bar"; in x + y</literal></entry>
-        <entry>Variable definition</entry>
-      </row>
-      <row>
-        <entry><literal>with pkgs.lib; head [ 1 2 3 ]</literal></entry>
-        <entry>Add all attributes from the given set to the scope
-        (evaluates to <literal>1</literal>)</entry>
-      </row>
-
-      <row>
-        <entry namest="c1" nameend="c2"><emphasis>Functions (lambdas)</emphasis></entry>
-      </row>
-      <row>
-        <entry><literal>x: x + 1</literal></entry>
-        <entry>A function that expects an integer and returns it increased by 1</entry>
-      </row>
-      <row>
-        <entry><literal>(x: x + 1) 100</literal></entry>
-        <entry>A function call (evaluates to 101)</entry>
-      </row>
-      <row>
-        <entry><literal>let inc = x: x + 1; in inc (inc (inc 100))</literal></entry>
-        <entry>A function bound to a variable and subsequently called by name (evaluates to 103)</entry>
-      </row>
-      <row>
-        <entry><literal>{ x, y }: x + y</literal></entry>
-        <entry>A function that expects a set with required attributes
-        <literal>x</literal> and <literal>y</literal> and concatenates
-        them</entry>
-      </row>
-      <row>
-        <entry><literal>{ x, y ? "bar" }: x + y</literal></entry>
-        <entry>A function that expects a set with required attribute
-        <literal>x</literal> and optional <literal>y</literal>, using
-        <literal>"bar"</literal> as default value for
-        <literal>y</literal></entry>
-      </row>
-      <row>
-        <entry><literal>{ x, y, ... }: x + y</literal></entry>
-        <entry>A function that expects a set with required attributes
-        <literal>x</literal> and <literal>y</literal> and ignores any
-        other attributes</entry>
-      </row>
-      <row>
-        <entry><literal>{ x, y } @ args: x + y</literal></entry>
-        <entry>A function that expects a set with required attributes
-        <literal>x</literal> and <literal>y</literal>, and binds the
-        whole set to <literal>args</literal></entry>
-      </row>
-
-      <row>
-        <entry namest="c1" nameend="c2"><emphasis>Built-in functions</emphasis></entry>
-      </row>
-      <row>
-        <entry><literal>import ./foo.nix</literal></entry>
-        <entry>Load and return Nix expression in given file</entry>
-      </row>
-      <row>
-        <entry><literal>map (x: x + x) [ 1 2 3 ]</literal></entry>
-        <entry>Apply a function to every element of a list (evaluates to <literal>[ 2 4 6 ]</literal>)</entry>
-      </row>
-      <!--
-      <row>
-        <entry><literal>throw "Urgh"</literal></entry>
-        <entry>Raise an error condition</entry>
-      </row>
-      -->
-
-    </tbody>
-  </tgroup>
-</informaltable>
-
-</section>
-
-
-</section>
-
-
-<!--===============================================================-->
-
-<section xml:id="sec-package-management"><title>Package management</title>
-
-<para>This section describes how to add additional packages to your
-system.  NixOS has two distinct styles of package management:
-
-<itemizedlist>
-
-  <listitem><para><emphasis>Declarative</emphasis>, where you declare
-  what packages you want in your
-  <filename>configuration.nix</filename>.  Every time you run
-  <command>nixos-rebuild</command>, NixOS will ensure that you get a
-  consistent set of binaries corresponding to your
-  specification.</para></listitem>
-
-  <listitem><para><emphasis>Ad hoc</emphasis>, where you install,
-  upgrade and uninstall packages via the <command>nix-env</command>
-  command.  This style allows mixing packages from different Nixpkgs
-  versions.  It’s the only choice for non-root
-  users.</para></listitem>
-
-</itemizedlist>
-
-</para>
-
-<para>The next two sections describe these two styles.</para>
-
-
-<section><title>Declarative package management</title>
-
-<para>With declarative package management, you specify which packages
-you want on your system by setting the option
-<option>environment.systemPackages</option>.  For instance, adding the
-following line to <filename>configuration.nix</filename> enables the
-Mozilla Thunderbird email application:
-
-<programlisting>
-environment.systemPackages = [ pkgs.thunderbird ];
-</programlisting>
-
-The effect of this specification is that the Thunderbird package from
-Nixpkgs will be built or downloaded as part of the system when you run
-<command>nixos-rebuild switch</command>.</para>
-
-<para>You can get a list of the available packages as follows:
-<screen>
-$ nix-env -qaP '*' --description
-nixos.pkgs.firefox   firefox-23.0   Mozilla Firefox - the browser, reloaded
-<replaceable>...</replaceable>
-</screen>
-
-The first column in the output is the <emphasis>attribute
-name</emphasis>, such as
-<literal>nixos.pkgs.thunderbird</literal>. (The
-<literal>nixos</literal> prefix allows distinguishing between
-different channels that you might have.)</para>
-
-<para>To “uninstall” a package, simply remove it from
-<option>environment.systemPackages</option> and run
-<command>nixos-rebuild switch</command>.</para>
-
-
-<section xml:id="sec-customising-packages"><title>Customising packages</title>
-
-<para>Some packages in Nixpkgs have options to enable or disable
-optional functionality or change other aspects of the package.  For
-instance, the Firefox wrapper package (which provides Firefox with a
-set of plugins such as the Adobe Flash player) has an option to enable
-the Google Talk plugin.  It can be set in
-<filename>configuration.nix</filename> as follows:
-
-<filename>
-nixpkgs.config.firefox.enableGoogleTalkPlugin = true;
-</filename>
-</para>
-
-<warning><para>Unfortunately, Nixpkgs currently lacks a way to query
-available configuration options.</para></warning>
-
-<para>Apart from high-level options, it’s possible to tweak a package
-in almost arbitrary ways, such as changing or disabling dependencies
-of a package.  For instance, the Emacs package in Nixpkgs by default
-has a dependency on GTK+ 2.  If you want to build it against GTK+ 3,
-you can specify that as follows:
-
-<programlisting>
-environment.systemPackages = [ (pkgs.emacs.override { gtk = pkgs.gtk3; }) ];
-</programlisting>
-
-The function <varname>override</varname> performs the call to the Nix
-function that produces Emacs, with the original arguments amended by
-the set of arguments specified by you.  So here the function argument
-<varname>gtk</varname> gets the value <literal>pkgs.gtk3</literal>,
-causing Emacs to depend on GTK+ 3.  (The parentheses are necessary
-because in Nix, function application binds more weakly than list
-construction, so without them,
-<literal>environment.systemPackages</literal> would be a list with two
-elements.)</para>
-
-<para>Even greater customisation is possible using the function
-<varname>overrideDerivation</varname>.  While the
-<varname>override</varname> mechanism above overrides the arguments of
-a package function, <varname>overrideDerivation</varname> allows
-changing the <emphasis>result</emphasis> of the function.  This
-permits changing any aspect of the package, such as the source code.
-For instance, if you want to override the source code of Emacs, you
-can say:
-
-<programlisting>
-environment.systemPackages =
-  [ (pkgs.lib.overrideDerivation pkgs.emacs (attrs: {
-      name = "emacs-25.0-pre";
-      src = /path/to/my/emacs/tree;
-    }))
-  ];
-</programlisting>
-
-Here, <varname>overrideDerivation</varname> takes the Nix derivation
-specified by <varname>pkgs.emacs</varname> and produces a new
-derivation in which the original’s <literal>name</literal> and
-<literal>src</literal> attribute have been replaced by the given
-values.  The original attributes are accessible via
-<varname>attrs</varname>.</para>
-
-<para>The overrides shown above are not global.  They do not affect
-the original package; other packages in Nixpkgs continue to depend on
-the original rather than the customised package.  This means that if
-another package in your system depends on the original package, you
-end up with two instances of the package.  If you want to have
-everything depend on your customised instance, you can apply a
-<emphasis>global</emphasis> override as follows:
-
-<screen>
-nixpkgs.config.packageOverrides = pkgs:
-  { emacs = pkgs.emacs.override { gtk = pkgs.gtk3; };
-  };
-</screen>
-
-The effect of this definition is essentially equivalent to modifying
-the <literal>emacs</literal> attribute in the Nixpkgs source tree.
-Any package in Nixpkgs that depends on <literal>emacs</literal> will
-be passed your customised instance.  (However, the value
-<literal>pkgs.emacs</literal> in
-<varname>nixpkgs.config.packageOverrides</varname> refers to the
-original rather than overridden instance, to prevent an infinite
-recursion.)</para>
-
-</section>
-
-<section xml:id="sec-custom-packages"><title>Adding custom packages</title>
-
-<para>It’s possible that a package you need is not available in NixOS.
-In that case, you can do two things.  First, you can clone the Nixpkgs
-repository, add the package to your clone, and (optionally) submit a
-patch or pull request to have it accepted into the main Nixpkgs
-repository.  This is described in detail in the <link
-xlink:href="http://nixos.org/nixpkgs/manual">Nixpkgs manual</link>.
-In short, you clone Nixpkgs:
-
-<screen>
-$ git clone git://github.com/NixOS/nixpkgs.git
-$ cd nixpkgs
-</screen>
-
-Then you write and test the package as described in the Nixpkgs
-manual.  Finally, you add it to
-<literal>environment.systemPackages</literal>, e.g.
-
-<programlisting>
-environment.systemPackages = [ pkgs.my-package ];
-</programlisting>
-
-and you run <command>nixos-rebuild</command>, specifying your own
-Nixpkgs tree:
-
-<screen>
-$ nixos-rebuild switch -I nixpkgs=/path/to/my/nixpkgs</screen>
-
-</para>
-
-<para>The second possibility is to add the package outside of the
-Nixpkgs tree.  For instance, here is how you specify a build of the
-<link xlink:href="http://www.gnu.org/software/hello/">GNU Hello</link>
-package directly in <filename>configuration.nix</filename>:
-
-<programlisting>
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
-Of course, you can also move the definition of
-<literal>my-hello</literal> into a separate Nix expression, e.g.
-<programlisting>
-environment.systemPackages = [ (import ./my-hello.nix) ];
-</programlisting>
-where <filename>my-hello.nix</filename> contains:
-<programlisting>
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
-This allows testing the package easily:
-<screen>
-$ nix-build my-hello.nix
-$ ./result/bin/hello
-Hello, world!
-</screen>
-
-</para>
-
-</section>
-
-</section>
-
-
-<section><title>Ad hoc package management</title>
-
-<para>With the command <command>nix-env</command>, you can install and
-uninstall packages from the command line.  For instance, to install
-Mozilla Thunderbird:
-
-<screen>
-$ nix-env -iA nixos.pkgs.thunderbird</screen>
-
-If you invoke this as root, the package is installed in the Nix
-profile <filename>/nix/var/nix/profiles/default</filename> and visible
-to all users of the system; otherwise, the package ends up in
-<filename>/nix/var/nix/profiles/per-user/<replaceable>username</replaceable>/profile</filename>
-and is not visible to other users.  The <option>-A</option> flag
-specifies the package by its attribute name; without it, the package
-is installed by matching against its package name
-(e.g. <literal>thunderbird</literal>).  The latter is slower because
-it requires matching against all available Nix packages, and is
-ambiguous if there are multiple matching packages.</para>
-
-<para>Packages come from the NixOS channel.  You typically upgrade a
-package by updating to the latest version of the NixOS channel:
-<screen>
-$ nix-channel --update nixos
-</screen>
-and then running <literal>nix-env -i</literal> again.  Other packages
-in the profile are <emphasis>not</emphasis> affected; this is the
-crucial difference with the declarative style of package management,
-where running <command>nixos-rebuild switch</command> causes all
-packages to be updated to their current versions in the NixOS channel.
-You can however upgrade all packages for which there is a newer
-version by doing:
-<screen>
-$ nix-env -u '*'
-</screen>
-</para>
-
-<para>A package can be uninstalled using the <option>-e</option>
-flag:
-<screen>
-$ nix-env -e thunderbird
-</screen>
-</para>
-
-<para>Finally, you can roll back an undesirable
-<command>nix-env</command> action:
-<screen>
-$ nix-env --rollback
-</screen>
-</para>
-
-<para><command>nix-env</command> has many more flags.  For details,
-see the
-<citerefentry><refentrytitle>nix-env</refentrytitle><manvolnum>1</manvolnum></citerefentry>
-manpage or the Nix manual.</para>
-
-</section>
-
-
-</section>
-
-
-<!--===============================================================-->
-
-<section xml:id="sec-user-management"><title>User management</title>
-
-<para>NixOS supports both declarative and imperative styles of user
-management.  In the declarative style, users are specified in
-<filename>configuration.nix</filename>.  For instance, the following
-states that a user account named <literal>alice</literal> shall exist:
-
-<programlisting>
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
-Note that <literal>alice</literal> is a member of the
-<literal>wheel</literal> and <literal>networkmanager</literal> groups,
-which allows her to use <command>sudo</command> to execute commands as
-<literal>root</literal> and to configure the network, respectively.
-Also note the SSH public key that allows remote logins with the
-corresponding private key. Users created in this way do not have a
-password by default, so they cannot log in via mechanisms that require
-a password. However, you can use the <command>passwd</command> program
-to set a password, which is retained across invocations of
-<command>nixos-rebuild</command>.</para>
-
-<para>If you set users.mutableUsers to false, then the contents of /etc/passwd
-and /etc/group will be congruent to your NixOS configuration. For instance,
-if you remove a user from users.extraUsers and run nixos-rebuild, the user
-account will cease to exist. Also, imperative commands for managing users
-and groups, such as useradd, are no longer available.</para>
-
-<para>A user ID (uid) is assigned automatically.  You can also specify
-a uid manually by adding
-
-<programlisting>
-    uid = 1000;
-</programlisting>
-
-to the user specification.</para>
-
-<para>Groups can be specified similarly.  The following states that a
-group named <literal>students</literal> shall exist:
-
-<programlisting>
-users.extraGroups.students.gid = 1000;
-</programlisting>
-
-As with users, the group ID (gid) is optional and will be assigned
-automatically if it’s missing.</para>
-
-<warning><para>Currently declarative user management is not perfect:
-<command>nixos-rebuild</command> does not know how to realise certain
-configuration changes.  This includes removing a user or group, and
-removing group membership from a user.</para></warning>
-
-<para>In the imperative style, users and groups are managed by
-commands such as <command>useradd</command>,
-<command>groupmod</command> and so on.  For instance, to create a user
-account named <literal>alice</literal>:
-
-<screen>
-$ useradd -m alice</screen>
-
-The flag <option>-m</option> causes the creation of a home directory
-for the new user, which is generally what you want.  The user does not
-have an initial password and therefore cannot log in.  A password can
-be set using the <command>passwd</command> utility:
-
-<screen>
-$ passwd alice
-Enter new UNIX password: ***
-Retype new UNIX password: ***
-</screen>
-
-A user can be deleted using <command>userdel</command>:
-
-<screen>
-$ userdel -r alice</screen>
-
-The flag <option>-r</option> deletes the user’s home directory.
-Accounts can be modified using <command>usermod</command>.  Unix
-groups can be managed using <command>groupadd</command>,
-<command>groupmod</command> and <command>groupdel</command>.</para>
-
-</section>
-
-
-<!--===============================================================-->
-
-<section><title>File systems</title>
-
-<para>You can define file systems using the
-<option>fileSystems</option> configuration option.  For instance, the
-following definition causes NixOS to mount the Ext4 file system on
-device <filename>/dev/disk/by-label/data</filename> onto the mount
-point <filename>/data</filename>:
-
-<programlisting>
-fileSystems."/data" =
-  { device = "/dev/disk/by-label/data";
-    fsType = "ext4";
-  };
-</programlisting>
-
-Mount points are created automatically if they don’t already exist.
-For <option>device</option>, it’s best to use the topology-independent
-device aliases in <filename>/dev/disk/by-label</filename> and
-<filename>/dev/disk/by-uuid</filename>, as these don’t change if the
-topology changes (e.g. if a disk is moved to another IDE
-controller).</para>
-
-<para>You can usually omit the file system type
-(<option>fsType</option>), since <command>mount</command> can usually
-detect the type and load the necessary kernel module automatically.
-However, if the file system is needed at early boot (in the initial
-ramdisk) and is not <literal>ext2</literal>, <literal>ext3</literal>
-or <literal>ext4</literal>, then it’s best to specify
-<option>fsType</option> to ensure that the kernel module is
-available.</para>
-
-<section><title>LUKS-encrypted file systems</title>
-
-<para>NixOS supports file systems that are encrypted using
-<emphasis>LUKS</emphasis> (Linux Unified Key Setup).  For example,
-here is how you create an encrypted Ext4 file system on the device
-<filename>/dev/sda2</filename>:
-
-<screen>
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
-To ensure that this file system is automatically mounted at boot time
-as <filename>/</filename>, add the following to
-<filename>configuration.nix</filename>:
-
-<programlisting>
-boot.initrd.luks.devices = [ { device = "/dev/sda2"; name = "crypted"; } ];
-fileSystems."/".device = "/dev/mapper/crypted";
-</programlisting>
-
-</para>
-
-</section>
-
-</section>
-
-
-<!--===============================================================-->
-
-<section xml:id="sec-x11"><title>X Window System</title>
-
-<para>The X Window System (X11) provides the basis of NixOS’ graphical
-user interface.  It can be enabled as follows:
-<programlisting>
-services.xserver.enable = true;
-</programlisting>
-The X server will automatically detect and use the appropriate video
-driver from a set of X.org drivers (such as <literal>vesa</literal>
-and <literal>intel</literal>).  You can also specify a driver
-manually, e.g.
-<programlisting>
-services.xserver.videoDrivers = [ "r128" ];
-</programlisting>
-to enable X.org’s <literal>xf86-video-r128</literal> driver.</para>
-
-<para>You also need to enable at least one desktop or window manager.
-Otherwise, you can only log into a plain undecorated
-<command>xterm</command> window.  Thus you should pick one or more of
-the following lines:
-<programlisting>
-services.xserver.desktopManager.kde4.enable = true;
-services.xserver.desktopManager.xfce.enable = true;
-services.xserver.windowManager.xmonad.enable = true;
-services.xserver.windowManager.twm.enable = true;
-services.xserver.windowManager.icewm.enable = true;
-</programlisting>
-</para>
-
-<para>NixOS’s default <emphasis>display manager</emphasis> (the
-program that provides a graphical login prompt and manages the X
-server) is SLiM.  You can select KDE’s <command>kdm</command> instead:
-<programlisting>
-services.xserver.displayManager.kdm.enable = true;
-</programlisting>
-</para>
-
-<para>The X server is started automatically at boot time.  If you
-don’t want this to happen, you can set:
-<programlisting>
-services.xserver.autorun = false;
-</programlisting>
-The X server can then be started manually:
-<screen>
-$ systemctl start display-manager.service
-</screen>
-</para>
-
-
-<section><title>NVIDIA graphics cards</title>
-
-<para>NVIDIA provides a proprietary driver for its graphics cards that
-has better 3D performance than the X.org drivers.  It is not enabled
-by default because it’s not free software.  You can enable it as follows:
-<programlisting>
-services.xserver.videoDrivers = [ "nvidia" ];
-</programlisting>
-You may need to reboot after enabling this driver to prevent a clash
-with other kernel modules.</para>
-
-<para>On 64-bit systems, if you want full acceleration for 32-bit
-programs such as Wine, you should also set the following:
-<programlisting>
-services.xserver.driSupport32Bit = true;
-</programlisting>
-</para>
-
-</section>
-
-
-<section><title>Touchpads</title>
-
-<para>Support for Synaptics touchpads (found in many laptops such as
-the Dell Latitude series) can be enabled as follows:
-<programlisting>
-services.xserver.synaptics.enable = true;
-</programlisting>
-The driver has many options (see <xref linkend="ch-options"/>).  For
-instance, the following enables two-finger scrolling:
-<programlisting>
-services.xserver.synaptics.twoFingerScroll = true;
-</programlisting>
-</para>
-
-</section>
-
-
-</section>
-
-
-<!--===============================================================-->
-
-<section xml:id="sec-networking"><title>Networking</title>
-
-<section xml:id="sec-networkmanager"><title>NetworkManager</title>
-
-<para>To facilitate network configuration, some desktop environments
-use NetworkManager. You can enable NetworkManager by setting:
-
-<programlisting>
-services.networkmanager.enable = true;
-</programlisting>
-
-Some desktop managers (e.g., GNOME) enable NetworkManager
-automatically for you.</para>
-
-<para>All users that should have permission to change network settings
-must belong to the <code>networkmanager</code> group.</para>
-
-<note><para><code>services.networkmanager</code> and
-<code>services.wireless</code> can not be enabled at the same time:
-you can still connect to the wireless networks using
-NetworkManager.</para></note>
-
-</section>
-
-<section xml:id="sec-ssh"><title>Secure shell access</title>
-
-<para>Secure shell (SSH) access to your machine can be enabled by
-setting:
-
-<programlisting>
-services.openssh.enable = true;
-</programlisting>
-
-By default, root logins using a password are disallowed.  They can be
-disabled entirely by setting
-<literal>services.openssh.permitRootLogin</literal> to
-<literal>"no"</literal>.</para>
-
-<para>You can declaratively specify authorised RSA/DSA public keys for
-a user as follows:
-
-<!-- FIXME: this might not work if the user is unmanaged. -->
-<programlisting>
-users.extraUsers.alice.openssh.authorizedKeys.keys =
-  [ "ssh-dss AAAAB3NzaC1kc3MAAACBAPIkGWVEt4..." ];
-</programlisting>
-
-</para>
-
-</section>
-
-
-<section xml:id="sec-ipv4"><title>IPv4 configuration</title>
-
-<para>By default, NixOS uses DHCP (specifically,
-<command>dhcpcd</command>) to automatically configure network
-interfaces.  However, you can configure an interface manually as
-follows:
-
-<programlisting>
-networking.interfaces.eth0 = { ipAddress = "192.168.1.2"; prefixLength = 24; };
-</programlisting>
-
-(The network prefix can also be specified using the option
-<literal>subnetMask</literal>,
-e.g. <literal>"255.255.255.0"</literal>, but this is deprecated.)
-Typically you’ll also want to set a default gateway and set of name
-servers:
-
-<programlisting>
-networking.defaultGateway = "192.168.1.1";
-networking.nameservers = [ "8.8.8.8" ];
-</programlisting>
-
-</para>
-
-<note><para>Statically configured interfaces are set up by the systemd
-service
-<replaceable>interface-name</replaceable><literal>-cfg.service</literal>.
-The default gateway and name server configuration is performed by
-<literal>network-setup.service</literal>.</para></note>
-
-<para>The host name is set using <option>networking.hostName</option>:
-
-<programlisting>
-networking.hostName = "cartman";
-</programlisting>
-
-The default host name is <literal>nixos</literal>.  Set it to the
-empty string (<literal>""</literal>) to allow the DHCP server to
-provide the host name.</para>
-
-</section>
-
-
-<section xml:id="sec-ipv6"><title>IPv6 configuration</title>
-
-<para>IPv6 is enabled by default.  Stateless address autoconfiguration
-is used to automatically assign IPv6 addresses to all interfaces.  You
-can disable IPv6 support globally by setting:
-
-<programlisting>
-networking.enableIPv6 = false;
-</programlisting>
-
-</para>
-
-</section>
-
-
-<section xml:id="sec-firewall"><title>Firewall</title>
-
-<para>NixOS has a simple stateful firewall that blocks incoming
-connections and other unexpected packets.  The firewall applies to
-both IPv4 and IPv6 traffic. It is enabled by default. It can be
-disabled as follows:
-
-<programlisting>
-networking.firewall.enable = false;
-</programlisting>
-
-If the firewall is enabled, you can open specific TCP ports to the
-outside world:
-
-<programlisting>
-networking.firewall.allowedTCPPorts = [ 80 443 ];
-</programlisting>
-
-Note that TCP port 22 (ssh) is opened automatically if the SSH daemon
-is enabled (<option>services.openssh.enable = true</option>).  UDP
-ports can be opened through
-<option>networking.firewall.allowedUDPPorts</option>.  Also of
-interest is
-
-<programlisting>
-networking.firewall.allowPing = true;
-</programlisting>
-
-to allow the machine to respond to ping requests.  (ICMPv6 pings are
-always allowed.)</para>
-
-</section>
-
-
-<section xml:id="sec-wireless"><title>Wireless networks</title>
-
-<para>For a desktop installation using NetworkManager (e.g., GNOME),
-you just have to make sure the user is in the
-<code>networkmanager</code> group and you can skip the rest of this
-section on wireless networks.</para>
-
-<para>
-NixOS will start wpa_supplicant for you if you enable this setting:
-
-<programlisting>
-networking.wireless.enable = true;
-</programlisting>
-
-NixOS currently does not generate wpa_supplicant's
-configuration file, <literal>/etc/wpa_supplicant.conf</literal>. You should edit this file
-yourself to define wireless networks, WPA keys and so on (see
-wpa_supplicant.conf(5)).
-</para>
-
-<para>
-If you are using WPA2 the <command>wpa_passphrase</command> tool might be useful
-to generate the <literal>wpa_supplicant.conf</literal>.
-
-<screen>
-$ wpa_passphrase ESSID PSK > /etc/wpa_supplicant.conf</screen>
-
-After you have edited the <literal>wpa_supplicant.conf</literal>,
-you need to restart the wpa_supplicant service.
-
-<screen>
-$ systemctl restart wpa_supplicant.service</screen>
-</para>
-
-
-</section>
-
-
-<section><title>Ad-hoc configuration</title>
-
-<para>You can use <option>networking.localCommands</option> to specify
-shell commands to be run at the end of
-<literal>network-setup.service</literal>.  This is useful for doing
-network configuration not covered by the existing NixOS modules.  For
-instance, to statically configure an IPv6 address:
-
-<programlisting>
-networking.localCommands =
-  ''
-    ip -6 addr add 2001:610:685:1::1/64 dev eth0
-  '';
-</programlisting>
-
-</para>
-
-</section>
-
-
-<!-- TODO: OpenVPN, NAT -->
-
-
-</section>
-
-
-<!--===============================================================-->
-
-<section xml:id="sec-kernel-config"><title>Linux kernel</title>
-
-<para>You can override the Linux kernel and associated packages using
-the option <option>boot.kernelPackages</option>.  For instance, this
-selects the Linux 3.10 kernel:
-<programlisting>
-boot.kernelPackages = pkgs.linuxPackages_3_10;
-</programlisting>
-Note that this not only replaces the kernel, but also packages that
-are specific to the kernel version, such as the NVIDIA video drivers.
-This ensures that driver packages are consistent with the
-kernel.</para>
-
-<para>The default Linux kernel configuration should be fine for most users. You can see the configuration of your current kernel with the following command:
-<programlisting>
-cat /proc/config.gz | gunzip
-</programlisting>
-If you want to change the kernel configuration, you can use the
-<option>packageOverrides</option> feature (see <xref
-linkend="sec-customising-packages" />).  For instance, to enable
-support for the kernel debugger KGDB:
-
-<programlisting>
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
-<varname>extraConfig</varname> takes a list of Linux kernel
-configuration options, one per line.  The name of the option should
-not include the prefix <literal>CONFIG_</literal>.  The option value
-is typically <literal>y</literal>, <literal>n</literal> or
-<literal>m</literal> (to build something as a kernel module).</para>
-
-<para>Kernel modules for hardware devices are generally loaded
-automatically by <command>udev</command>.  You can force a module to
-be loaded via <option>boot.kernelModules</option>, e.g.
-<programlisting>
-boot.kernelModules = [ "fuse" "kvm-intel" "coretemp" ];
-</programlisting>
-If the module is required early during the boot (e.g. to mount the
-root file system), you can use
-<option>boot.initrd.extraKernelModules</option>:
-<programlisting>
-boot.initrd.extraKernelModules = [ "cifs" ];
-</programlisting>
-This causes the specified modules and their dependencies to be added
-to the initial ramdark.</para>
-
-<para>Kernel runtime parameters can be set through
-<option>boot.kernel.sysctl</option>, e.g.
-<programlisting>
-boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 120;
-</programlisting>
-sets the kernel’s TCP keepalive time to 120 seconds.  To see the
-available parameters, run <command>sysctl -a</command>.</para>
-
-</section>
-
-
-<!-- Apache; libvirtd virtualisation -->
-
-
-</chapter>
diff --git a/nixos/doc/manual/configuration/abstractions.xml b/nixos/doc/manual/configuration/abstractions.xml
new file mode 100644
index 000000000000..c3636624d473
--- /dev/null
+++ b/nixos/doc/manual/configuration/abstractions.xml
@@ -0,0 +1,166 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-module-abstractions">
+    
+    <title>Abstractions</title>
+        
+    <para>If you find yourself repeating yourself over and over, it’s time
+        to abstract.  Take, for instance, this Apache HTTP Server configuration:
+        
+        <programlisting>
+{
+  services.httpd.virtualHosts =
+    [ { hostName = "example.org";
+        documentRoot = "/webroot";
+        adminAddr = "alice@example.org";
+        enableUserDir = true;
+      }
+      { hostName = "example.org";
+        documentRoot = "/webroot";
+        adminAddr = "alice@example.org";
+        enableUserDir = true;
+        enableSSL = true;
+        sslServerCert = "/root/ssl-example-org.crt";
+        sslServerKey = "/root/ssl-example-org.key";
+      }
+    ];
+}
+</programlisting>
+        
+        It defines two virtual hosts with nearly identical configuration; the
+        only difference is that the second one has SSL enabled.  To prevent
+        this duplication, we can use a <literal>let</literal>:
+        
+        <programlisting>
+let
+  exampleOrgCommon =
+    { hostName = "example.org";
+      documentRoot = "/webroot";
+      adminAddr = "alice@example.org";
+      enableUserDir = true;
+    };
+in
+{
+  services.httpd.virtualHosts =
+    [ exampleOrgCommon
+      (exampleOrgCommon // {
+        enableSSL = true;
+        sslServerCert = "/root/ssl-example-org.crt";
+        sslServerKey = "/root/ssl-example-org.key";
+      })
+    ];
+}
+</programlisting>
+        
+        The <literal>let exampleOrgCommon =
+            <replaceable>...</replaceable></literal> defines a variable named
+        <literal>exampleOrgCommon</literal>.  The <literal>//</literal>
+        operator merges two attribute sets, so the configuration of the second
+        virtual host is the set <literal>exampleOrgCommon</literal> extended
+        with the SSL options.</para>
+    
+    <para>You can write a <literal>let</literal> wherever an expression is
+        allowed.  Thus, you also could have written:
+        
+        <programlisting>
+{
+  services.httpd.virtualHosts =
+    let exampleOrgCommon = <replaceable>...</replaceable>; in
+    [ exampleOrgCommon
+      (exampleOrgCommon // { <replaceable>...</replaceable> })
+    ];
+}
+</programlisting>
+        
+        but not <literal>{ let exampleOrgCommon =
+            <replaceable>...</replaceable>; in <replaceable>...</replaceable>;
+            }</literal> since attributes (as opposed to attribute values) are not
+        expressions.</para>
+    
+    <para><emphasis>Functions</emphasis> provide another method of
+        abstraction.  For instance, suppose that we want to generate lots of
+        different virtual hosts, all with identical configuration except for
+        the host name.  This can be done as follows:
+        
+        <programlisting>
+{
+  services.httpd.virtualHosts =
+    let
+      makeVirtualHost = name:
+        { hostName = name;
+          documentRoot = "/webroot";
+          adminAddr = "alice@example.org";
+        };
+    in
+      [ (makeVirtualHost "example.org")
+        (makeVirtualHost "example.com")
+        (makeVirtualHost "example.gov")
+        (makeVirtualHost "example.nl")
+      ];
+}
+</programlisting>
+        
+        Here, <varname>makeVirtualHost</varname> is a function that takes a
+        single argument <literal>name</literal> and returns the configuration
+        for a virtual host.  That function is then called for several names to
+        produce the list of virtual host configurations.</para>
+    
+    <para>We can further improve on this by using the function
+        <varname>map</varname>, which applies another function to every
+        element in a list:
+        
+        <programlisting>
+{
+  services.httpd.virtualHosts =
+    let
+      makeVirtualHost = <replaceable>...</replaceable>;
+    in map makeVirtualHost
+      [ "example.org" "example.com" "example.gov" "example.nl" ];
+}
+</programlisting>
+        
+        (The function <literal>map</literal> is called a
+        <emphasis>higher-order function</emphasis> because it takes another
+        function as an argument.)</para>
+    
+    <para>What if you need more than one argument, for instance, if we
+        want to use a different <literal>documentRoot</literal> for each
+        virtual host?  Then we can make <varname>makeVirtualHost</varname> a
+        function that takes a <emphasis>set</emphasis> as its argument, like this:
+        
+        <programlisting>
+{
+  services.httpd.virtualHosts =
+    let
+      makeVirtualHost = { name, root }:
+        { hostName = name;
+          documentRoot = root;
+          adminAddr = "alice@example.org";
+        };
+    in map makeVirtualHost
+      [ { name = "example.org"; root = "/sites/example.org"; }
+        { name = "example.com"; root = "/sites/example.com"; }
+        { name = "example.gov"; root = "/sites/example.gov"; }
+        { name = "example.nl"; root = "/sites/example.nl"; }
+      ];
+}
+</programlisting>
+        
+        But in this case (where every root is a subdirectory of
+        <filename>/sites</filename> named after the virtual host), it would
+        have been shorter to define <varname>makeVirtualHost</varname> as
+        <programlisting>
+makeVirtualHost = name:
+  { hostName = name;
+    documentRoot = "/sites/${name}";
+    adminAddr = "alice@example.org";
+  };
+</programlisting>
+        
+        Here, the construct
+        <literal>${<replaceable>...</replaceable>}</literal> allows the result
+        of an expression to be spliced into a string.</para>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ad_hoc_network_config.xml b/nixos/doc/manual/configuration/ad_hoc_network_config.xml
new file mode 100644
index 000000000000..12fb008b5c5b
--- /dev/null
+++ b/nixos/doc/manual/configuration/ad_hoc_network_config.xml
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
diff --git a/nixos/doc/manual/configuration/ad_hoc_packages.xml b/nixos/doc/manual/configuration/ad_hoc_packages.xml
new file mode 100644
index 000000000000..397a45438356
--- /dev/null
+++ b/nixos/doc/manual/configuration/ad_hoc_packages.xml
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
diff --git a/nixos/doc/manual/configuration/adding_custom_packages.xml b/nixos/doc/manual/configuration/adding_custom_packages.xml
new file mode 100644
index 000000000000..d7e45238c179
--- /dev/null
+++ b/nixos/doc/manual/configuration/adding_custom_packages.xml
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
diff --git a/nixos/doc/manual/configuration/config_file.xml b/nixos/doc/manual/configuration/config_file.xml
new file mode 100644
index 000000000000..d9df79479922
--- /dev/null
+++ b/nixos/doc/manual/configuration/config_file.xml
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
diff --git a/nixos/doc/manual/configuration/config_syntax.xml b/nixos/doc/manual/configuration/config_syntax.xml
new file mode 100644
index 000000000000..c35107ecb932
--- /dev/null
+++ b/nixos/doc/manual/configuration/config_syntax.xml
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
+    <xi:include href="config_file.xml" />
+    <xi:include href="abstractions.xml" />
+    <xi:include href="modularity.xml" />
+    <xi:include href="summary.xml" />
+
+</chapter>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/configuration.xml b/nixos/doc/manual/configuration/configuration.xml
new file mode 100644
index 000000000000..4fd10970fcb1
--- /dev/null
+++ b/nixos/doc/manual/configuration/configuration.xml
@@ -0,0 +1,28 @@
+<part xmlns="http://docbook.org/ns/docbook"
+      xmlns:xlink="http://www.w3.org/1999/xlink"
+      xmlns:xi="http://www.w3.org/2001/XInclude"
+      version="5.0"
+      xml:id="ch-configuration">
+   
+ <title>Configuration</title>
+
+  <partintro>
+    <para>This chapter describes how to configure various aspects of a
+      NixOS machine through the configuration file
+      <filename>/etc/nixos/configuration.nix</filename>.  As described in
+      <xref linkend="sec-changing-config" />, changes to this file only take
+      effect after you run <command>nixos-rebuild</command>.</para>
+  </partintro>
+
+  <xi:include href="config_syntax.xml" />
+  <xi:include href="package_mgmt.xml" />
+  <xi:include href="user_mgmt.xml" />
+  <xi:include href="file_systems.xml" />
+  <xi:include href="x_windows.xml" />
+  <xi:include href="networking.xml" />
+  <xi:include href="linux_kernel.xml" />
+
+
+<!-- Apache; libvirtd virtualisation -->
+
+</part>
diff --git a/nixos/doc/manual/configuration/customizing_packages.xml b/nixos/doc/manual/configuration/customizing_packages.xml
new file mode 100644
index 000000000000..c364a7ed2429
--- /dev/null
+++ b/nixos/doc/manual/configuration/customizing_packages.xml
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
diff --git a/nixos/doc/manual/configuration/declarative_packages.xml b/nixos/doc/manual/configuration/declarative_packages.xml
new file mode 100644
index 000000000000..ba6ec35c2090
--- /dev/null
+++ b/nixos/doc/manual/configuration/declarative_packages.xml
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
+    <xi:include href="customizing_packages.xml" />
+    <xi:include href="adding_custom_packages.xml" />
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/file_systems.xml b/nixos/doc/manual/configuration/file_systems.xml
new file mode 100644
index 000000000000..f0a0aee5e434
--- /dev/null
+++ b/nixos/doc/manual/configuration/file_systems.xml
@@ -0,0 +1,75 @@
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
+    <section><title>LUKS-encrypted file systems</title>
+        
+        <para>NixOS supports file systems that are encrypted using
+            <emphasis>LUKS</emphasis> (Linux Unified Key Setup).  For example,
+            here is how you create an encrypted Ext4 file system on the device
+            <filename>/dev/sda2</filename>:
+            
+            <screen>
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
+            To ensure that this file system is automatically mounted at boot time
+            as <filename>/</filename>, add the following to
+            <filename>configuration.nix</filename>:
+            
+            <programlisting>
+boot.initrd.luks.devices = [ { device = "/dev/sda2"; name = "crypted"; } ];
+fileSystems."/".device = "/dev/mapper/crypted";
+</programlisting>
+            
+        </para>
+        
+    </section>
+    
+</chapter>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/firewall.xml b/nixos/doc/manual/configuration/firewall.xml
new file mode 100644
index 000000000000..402fdf6d63e3
--- /dev/null
+++ b/nixos/doc/manual/configuration/firewall.xml
@@ -0,0 +1,38 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-firewall">
+    
+    <title>Firewall</title>
+    
+    <para>NixOS has a simple stateful firewall that blocks incoming
+        connections and other unexpected packets.  The firewall applies to
+        both IPv4 and IPv6 traffic. It is enabled by default. It can be
+        disabled as follows:
+        
+        <programlisting>
+networking.firewall.enable = false;
+</programlisting>
+        
+        If the firewall is enabled, you can open specific TCP ports to the
+        outside world:
+        
+        <programlisting>
+networking.firewall.allowedTCPPorts = [ 80 443 ];
+</programlisting>
+        
+        Note that TCP port 22 (ssh) is opened automatically if the SSH daemon
+        is enabled (<option>services.openssh.enable = true</option>).  UDP
+        ports can be opened through
+        <option>networking.firewall.allowedUDPPorts</option>.  Also of
+        interest is
+        
+        <programlisting>
+networking.firewall.allowPing = true;
+</programlisting>
+        
+        to allow the machine to respond to ping requests.  (ICMPv6 pings are
+        always allowed.)</para>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ipv4_config.xml b/nixos/doc/manual/configuration/ipv4_config.xml
new file mode 100644
index 000000000000..aba197302000
--- /dev/null
+++ b/nixos/doc/manual/configuration/ipv4_config.xml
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
diff --git a/nixos/doc/manual/configuration/ipv6_config.xml b/nixos/doc/manual/configuration/ipv6_config.xml
new file mode 100644
index 000000000000..800f1eb7c213
--- /dev/null
+++ b/nixos/doc/manual/configuration/ipv6_config.xml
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
diff --git a/nixos/doc/manual/configuration/linux_kernel.xml b/nixos/doc/manual/configuration/linux_kernel.xml
new file mode 100644
index 000000000000..99b9cfeaff63
--- /dev/null
+++ b/nixos/doc/manual/configuration/linux_kernel.xml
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
diff --git a/nixos/doc/manual/configuration/modularity.xml b/nixos/doc/manual/configuration/modularity.xml
new file mode 100644
index 000000000000..7a07c60c81ef
--- /dev/null
+++ b/nixos/doc/manual/configuration/modularity.xml
@@ -0,0 +1,143 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-modularity">
+    
+    <title>Modularity</title>
+    
+    <para>The NixOS configuration mechanism is modular.  If your
+        <filename>configuration.nix</filename> becomes too big, you can split
+        it into multiple files.  Likewise, if you have multiple NixOS
+        configurations (e.g. for different computers) with some commonality,
+        you can move the common configuration into a shared file.</para>
+    
+    <para>Modules have exactly the same syntax as
+        <filename>configuration.nix</filename>.  In fact,
+        <filename>configuration.nix</filename> is itself a module.  You can
+        use other modules by including them from
+        <filename>configuration.nix</filename>, e.g.:
+        
+        <programlisting>
+{ config, pkgs, ... }:
+
+{ imports = [ ./vpn.nix ./kde.nix ];
+  services.httpd.enable = true;
+  environment.systemPackages = [ pkgs.emacs ];
+  <replaceable>...</replaceable>
+}
+</programlisting>
+        
+        Here, we include two modules from the same directory,
+        <filename>vpn.nix</filename> and <filename>kde.nix</filename>.  The
+        latter might look like this:
+        
+        <programlisting>
+{ config, pkgs, ... }:
+
+{ services.xserver.enable = true;
+  services.xserver.displayManager.kdm.enable = true;
+  services.xserver.desktopManager.kde4.enable = true;
+  environment.systemPackages = [ pkgs.kde4.kscreensaver ];
+}
+</programlisting>
+        
+        Note that both <filename>configuration.nix</filename> and
+        <filename>kde.nix</filename> define the option
+        <option>environment.systemPackages</option>.  When multiple modules
+        define an option, NixOS will try to <emphasis>merge</emphasis> the
+        definitions.  In the case of
+        <option>environment.systemPackages</option>, that’s easy: the lists of
+        packages can simply be concatenated.  The value in
+        <filename>configuration.nix</filename> is merged last, so for
+        list-type options, it will appear at the end of the merged list. If
+        you want it to appear first, you can use <varname>mkBefore</varname>:
+        
+        <programlisting>
+boot.kernelModules = mkBefore [ "kvm-intel" ];
+</programlisting>
+        
+        This causes the <literal>kvm-intel</literal> kernel module to be
+        loaded before any other kernel modules.</para>
+    
+    <para>For other types of options, a merge may not be possible. For
+        instance, if two modules define
+        <option>services.httpd.adminAddr</option>,
+        <command>nixos-rebuild</command> will give an error:
+        
+        <screen>
+The unique option `services.httpd.adminAddr' is defined multiple times, in `/etc/nixos/httpd.nix' and `/etc/nixos/configuration.nix'.
+</screen>
+        
+        When that happens, it’s possible to force one definition take
+        precedence over the others:
+        
+        <programlisting>
+services.httpd.adminAddr = pkgs.lib.mkForce "bob@example.org";
+</programlisting>
+        
+    </para>
+    
+    <para>When using multiple modules, you may need to access
+        configuration values defined in other modules.  This is what the
+        <varname>config</varname> function argument is for: it contains the
+        complete, merged system configuration.  That is,
+        <varname>config</varname> is the result of combining the
+        configurations returned by every module<footnote><para>If you’re
+            wondering how it’s possible that the (indirect)
+            <emphasis>result</emphasis> of a function is passed as an
+            <emphasis>input</emphasis> to that same function: that’s because Nix
+            is a “lazy” language — it only computes values when they are needed.
+            This works as long as no individual configuration value depends on
+            itself.</para></footnote>.  For example, here is a module that adds
+        some packages to <option>environment.systemPackages</option> only if
+        <option>services.xserver.enable</option> is set to
+        <literal>true</literal> somewhere else:
+        
+        <programlisting>
+{ config, pkgs, ... }:
+
+{ environment.systemPackages =
+    if config.services.xserver.enable then
+      [ pkgs.firefox
+        pkgs.thunderbird
+      ]
+    else
+      [ ];
+}
+</programlisting>
+        
+    </para>
+    
+    <para>With multiple modules, it may not be obvious what the final
+        value of a configuration option is.  The command
+        <option>nixos-option</option> allows you to find out:
+        
+        <screen>
+$ nixos-option services.xserver.enable
+true
+
+$ nixos-option boot.kernelModules
+[ "tun" "ipv6" "loop" <replaceable>...</replaceable> ]
+</screen>
+        
+        Interactive exploration of the configuration is possible using
+        <command
+            xlink:href="https://github.com/edolstra/nix-repl">nix-repl</command>,
+        a read-eval-print loop for Nix expressions.  It’s not installed by
+        default; run <literal>nix-env -i nix-repl</literal> to get it.  A
+        typical use:
+        
+        <screen>
+$ nix-repl '&lt;nixos>'
+
+nix-repl> config.networking.hostName
+"mandark"
+
+nix-repl> map (x: x.hostName) config.services.httpd.virtualHosts
+[ "example.org" "example.gov" ]
+</screen>
+        
+    </para>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/network_manager.xml b/nixos/doc/manual/configuration/network_manager.xml
new file mode 100644
index 000000000000..6b03d9c2e7f7
--- /dev/null
+++ b/nixos/doc/manual/configuration/network_manager.xml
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
diff --git a/nixos/doc/manual/configuration/networking.xml b/nixos/doc/manual/configuration/networking.xml
new file mode 100644
index 000000000000..bbd50a627dc7
--- /dev/null
+++ b/nixos/doc/manual/configuration/networking.xml
@@ -0,0 +1,34 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-networking">
+    
+    
+    <title>Networking</title>
+    
+    <para>This section describes how to configure networking components on your NixOS machine.</para>
+    
+    <xi:include href="network_manager.xml" />
+    <xi:include href="ssh.xml" />
+    <xi:include href="ipv4_config.xml" />
+    <xi:include href="ipv6_config.xml" />
+    <xi:include href="firewall.xml" />
+    <xi:include href="wireless.xml" />
+    <xi:include href="ad_hoc_network_config.xml" />
+    
+    
+    
+    
+    
+    
+    
+    
+    
+
+    
+    
+    <!-- TODO: OpenVPN, NAT -->
+    
+    
+</chapter>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/package_mgmt.xml b/nixos/doc/manual/configuration/package_mgmt.xml
new file mode 100644
index 000000000000..8e93e30a28fc
--- /dev/null
+++ b/nixos/doc/manual/configuration/package_mgmt.xml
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
+    <xi:include href="declarative_packages.xml" />   
+    <xi:include href="ad_hoc_packages.xml" />
+    
+    
+    
+</chapter>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/ssh.xml b/nixos/doc/manual/configuration/ssh.xml
new file mode 100644
index 000000000000..4f3d4d4d41c7
--- /dev/null
+++ b/nixos/doc/manual/configuration/ssh.xml
@@ -0,0 +1,32 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-ssh">
+    
+    <title>Secure Shell Access</title>
+    
+    <para>Secure shell (SSH) access to your machine can be enabled by
+        setting:
+        
+        <programlisting>
+services.openssh.enable = true;
+</programlisting>
+        
+        By default, root logins using a password are disallowed.  They can be
+        disabled entirely by setting
+        <literal>services.openssh.permitRootLogin</literal> to
+        <literal>"no"</literal>.</para>
+    
+    <para>You can declaratively specify authorised RSA/DSA public keys for
+        a user as follows:
+        
+        <!-- FIXME: this might not work if the user is unmanaged. -->
+        <programlisting>
+users.extraUsers.alice.openssh.authorizedKeys.keys =
+  [ "ssh-dss AAAAB3NzaC1kc3MAAACBAPIkGWVEt4..." ];
+</programlisting>
+        
+    </para>
+    
+</section>
diff --git a/nixos/doc/manual/configuration/summary.xml b/nixos/doc/manual/configuration/summary.xml
new file mode 100644
index 000000000000..c37b9eba9fd9
--- /dev/null
+++ b/nixos/doc/manual/configuration/summary.xml
@@ -0,0 +1,191 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-nix-syntax-summary">
+    
+    <title>Syntax Summary</title>
+    
+    <para>Below is a summary of the most important syntactic constructs in
+        the Nix expression language.  It’s not complete.  In particular, there
+        are many other built-in functions.  See the <link
+            xlink:href="http://nixos.org/nix/manual/#chap-writing-nix-expressions">Nix
+            manual</link> for the rest.</para>
+    
+    <informaltable frame='none'>
+        <tgroup cols='2'>
+            <colspec colname='c1' rowsep='1' colsep='1' />
+            <colspec colname='c2' rowsep='1' />
+            <thead>
+                <row>
+                    <entry>Example</entry>
+                    <entry>Description</entry>
+                </row>
+            </thead>
+            <tbody>
+                
+                <row>
+                    <entry namest="c1" nameend="c2"><emphasis>Basic values</emphasis></entry>
+                </row>
+                <row>
+                    <entry><literal>"Hello world"</literal></entry>
+                    <entry>A string</entry>
+                </row>
+                <row>
+                    <entry><literal>"${pkgs.bash}/bin/sh"</literal></entry>
+                    <entry>A string containing an expression (expands to <literal>"/nix/store/<replaceable>hash</replaceable>-bash-<replaceable>version</replaceable>/bin/sh"</literal>)</entry>
+                </row>
+                <row>
+                    <entry><literal>true</literal>, <literal>false</literal></entry>
+                    <entry>Booleans</entry>
+                </row>
+                <row>
+                    <entry><literal>123</literal></entry>
+                    <entry>An integer</entry>
+                </row>
+                <row>
+                    <entry><literal>./foo.png</literal></entry>
+                    <entry>A path (relative to the containing Nix expression)</entry>
+                </row>
+                
+                <row>
+                    <entry namest="c1" nameend="c2"><emphasis>Compound values</emphasis></entry>
+                </row>
+                <row>
+                    <entry><literal>{ x = 1; y = 2; }</literal></entry>
+                    <entry>An set with attributes names <literal>x</literal> and <literal>y</literal></entry>
+                </row>
+                <row>
+                    <entry><literal>{ foo.bar = 1; }</literal></entry>
+                    <entry>A nested set, equivalent to <literal>{ foo = { bar = 1; }; }</literal></entry>
+                </row>
+                <row>
+                    <entry><literal>rec { x = "bla"; y = x + "bar"; }</literal></entry>
+                    <entry>A recursive set, equivalent to <literal>{ x = "foo"; y = "foobar"; }</literal></entry>
+                </row>
+                <row>
+                    <entry><literal>[ "foo" "bar" ]</literal></entry>
+                    <entry>A list with two elements</entry>
+                </row>
+                
+                <row>
+                    <entry namest="c1" nameend="c2"><emphasis>Operators</emphasis></entry>
+                </row>
+                <row>
+                    <entry><literal>"foo" + "bar"</literal></entry>
+                    <entry>String concatenation</entry>
+                </row>
+                <row>
+                    <entry><literal>1 + 2</literal></entry>
+                    <entry>Integer addition</entry>
+                </row>
+                <row>
+                    <entry><literal>"foo" == "f" + "oo"</literal></entry>
+                    <entry>Equality test (evaluates to <literal>true</literal>)</entry>
+                </row>
+                <row>
+                    <entry><literal>"foo" != "bar"</literal></entry>
+                    <entry>Inequality test (evaluates to <literal>true</literal>)</entry>
+                </row>
+                <row>
+                    <entry><literal>!true</literal></entry>
+                    <entry>Boolean negation</entry>
+                </row>
+                <row>
+                    <entry><literal>{ x = 1; y = 2; }.x</literal></entry>
+                    <entry>Attribute selection (evaluates to <literal>1</literal>)</entry>
+                </row>
+                <row>
+                    <entry><literal>{ x = 1; y = 2; }.z or 3</literal></entry>
+                    <entry>Attribute selection with default (evaluates to <literal>3</literal>)</entry>
+                </row>
+                <row>
+                    <entry><literal>{ x = 1; y = 2; } // { z = 3; }</literal></entry>
+                    <entry>Merge two sets (attributes in the right-hand set taking precedence)</entry>
+                </row>
+                
+                <row>
+                    <entry namest="c1" nameend="c2"><emphasis>Control structures</emphasis></entry>
+                </row>
+                <row>
+                    <entry><literal>if 1 + 1 == 2 then "yes!" else "no!"</literal></entry>
+                    <entry>Conditional expression</entry>
+                </row>
+                <row>
+                    <entry><literal>assert 1 + 1 == 2; "yes!"</literal></entry>
+                    <entry>Assertion check (evaluates to <literal>"yes!"</literal>)</entry>
+                </row>
+                <row>
+                    <entry><literal>let x = "foo"; y = "bar"; in x + y</literal></entry>
+                    <entry>Variable definition</entry>
+                </row>
+                <row>
+                    <entry><literal>with pkgs.lib; head [ 1 2 3 ]</literal></entry>
+                    <entry>Add all attributes from the given set to the scope
+                        (evaluates to <literal>1</literal>)</entry>
+                </row>
+                
+                <row>
+                    <entry namest="c1" nameend="c2"><emphasis>Functions (lambdas)</emphasis></entry>
+                </row>
+                <row>
+                    <entry><literal>x: x + 1</literal></entry>
+                    <entry>A function that expects an integer and returns it increased by 1</entry>
+                </row>
+                <row>
+                    <entry><literal>(x: x + 1) 100</literal></entry>
+                    <entry>A function call (evaluates to 101)</entry>
+                </row>
+                <row>
+                    <entry><literal>let inc = x: x + 1; in inc (inc (inc 100))</literal></entry>
+                    <entry>A function bound to a variable and subsequently called by name (evaluates to 103)</entry>
+                </row>
+                <row>
+                    <entry><literal>{ x, y }: x + y</literal></entry>
+                    <entry>A function that expects a set with required attributes
+                        <literal>x</literal> and <literal>y</literal> and concatenates
+                        them</entry>
+                </row>
+                <row>
+                    <entry><literal>{ x, y ? "bar" }: x + y</literal></entry>
+                    <entry>A function that expects a set with required attribute
+                        <literal>x</literal> and optional <literal>y</literal>, using
+                        <literal>"bar"</literal> as default value for
+                        <literal>y</literal></entry>
+                </row>
+                <row>
+                    <entry><literal>{ x, y, ... }: x + y</literal></entry>
+                    <entry>A function that expects a set with required attributes
+                        <literal>x</literal> and <literal>y</literal> and ignores any
+                        other attributes</entry>
+                </row>
+                <row>
+                    <entry><literal>{ x, y } @ args: x + y</literal></entry>
+                    <entry>A function that expects a set with required attributes
+                        <literal>x</literal> and <literal>y</literal>, and binds the
+                        whole set to <literal>args</literal></entry>
+                </row>
+                
+                <row>
+                    <entry namest="c1" nameend="c2"><emphasis>Built-in functions</emphasis></entry>
+                </row>
+                <row>
+                    <entry><literal>import ./foo.nix</literal></entry>
+                    <entry>Load and return Nix expression in given file</entry>
+                </row>
+                <row>
+                    <entry><literal>map (x: x + x) [ 1 2 3 ]</literal></entry>
+                    <entry>Apply a function to every element of a list (evaluates to <literal>[ 2 4 6 ]</literal>)</entry>
+                </row>
+                <!--
+      <row>
+        <entry><literal>throw "Urgh"</literal></entry>
+        <entry>Raise an error condition</entry>
+      </row>
+      -->
+                
+            </tbody>
+        </tgroup>
+    </informaltable>
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/user_mgmt.xml b/nixos/doc/manual/configuration/user_mgmt.xml
new file mode 100644
index 000000000000..0fc53af89a2e
--- /dev/null
+++ b/nixos/doc/manual/configuration/user_mgmt.xml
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
diff --git a/nixos/doc/manual/configuration/wireless.xml b/nixos/doc/manual/configuration/wireless.xml
new file mode 100644
index 000000000000..f43a594e0ac3
--- /dev/null
+++ b/nixos/doc/manual/configuration/wireless.xml
@@ -0,0 +1,42 @@
+<section xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    xmlns:xi="http://www.w3.org/2001/XInclude"
+    version="5.0"
+    xml:id="sec-wireless">
+    
+    <title>Wireless Networks</title>
+    
+    <para>For a desktop installation using NetworkManager (e.g., GNOME),
+        you just have to make sure the user is in the
+        <code>networkmanager</code> group and you can skip the rest of this
+        section on wireless networks.</para>
+    
+    <para>
+        NixOS will start wpa_supplicant for you if you enable this setting:
+        
+        <programlisting>
+networking.wireless.enable = true;
+</programlisting>
+        
+        NixOS currently does not generate wpa_supplicant's
+        configuration file, <literal>/etc/wpa_supplicant.conf</literal>. You should edit this file
+        yourself to define wireless networks, WPA keys and so on (see
+        wpa_supplicant.conf(5)).
+    </para>
+    
+    <para>
+        If you are using WPA2 the <command>wpa_passphrase</command> tool might be useful
+        to generate the <literal>wpa_supplicant.conf</literal>.
+        
+        <screen>
+$ wpa_passphrase ESSID PSK > /etc/wpa_supplicant.conf</screen>
+        
+        After you have edited the <literal>wpa_supplicant.conf</literal>,
+        you need to restart the wpa_supplicant service.
+        
+        <screen>
+$ systemctl restart wpa_supplicant.service</screen>
+    </para>
+    
+    
+</section>
\ No newline at end of file
diff --git a/nixos/doc/manual/configuration/x_windows.xml b/nixos/doc/manual/configuration/x_windows.xml
new file mode 100644
index 000000000000..b2763df80bd2
--- /dev/null
+++ b/nixos/doc/manual/configuration/x_windows.xml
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
diff --git a/nixos/doc/manual/installation.xml b/nixos/doc/manual/installation.xml
deleted file mode 100644
index 4cbfcc229fa4..000000000000
--- a/nixos/doc/manual/installation.xml
+++ /dev/null
@@ -1,570 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="ch-installation">
-
-<title>Installing NixOS</title>
-
-
-<!--===============================================================-->
-
-<section xml:id="sec-obtaining">
-
-<title>Obtaining NixOS</title>
-
-<para>NixOS ISO images can be downloaded from the <link
-xlink:href="http://nixos.org/nixos/download.html">NixOS
-homepage</link>.  These can be burned onto a CD.  It is also possible
-to copy them onto a USB stick and install NixOS from there.  For
-details, see the <link
-xlink:href="https://nixos.org/wiki/Installing_NixOS_from_a_USB_stick">NixOS
-Wiki</link>.</para>
-
-<para>As an alternative to installing NixOS yourself, you can get a
-running NixOS system through several other means:
-
-<itemizedlist>
-  <listitem>
-    <para>Using virtual appliances in Open Virtualization Format (OVF)
-    that can be imported into VirtualBox.  These are available from
-    the <link xlink:href="http://nixos.org/nixos/download.html">NixOS
-    homepage</link>.</para>
-  </listitem>
-  <listitem>
-    <para>Using AMIs for Amazon’s EC2.  To find one for your region
-    and instance type, please refer to the <link
-    xlink:href="https://github.com/NixOS/nixops/blob/master/nix/ec2-amis.nix">list
-    of most recent AMIs</link>.</para>
-  </listitem>
-  <listitem>
-    <para>Using NixOps, the NixOS-based cloud deployment tool, which
-    allows you to provision VirtualBox and EC2 NixOS instances from
-    declarative specifications.  Check out the <link
-    xlink:href="https://github.com/NixOS/nixops">NixOps
-    homepage</link> for details.</para>
-  </listitem>
-</itemizedlist>
-
-</para>
-
-</section>
-
-
-<!--===============================================================-->
-
-<section xml:id="sec-installation">
-
-<title>Installation</title>
-
-<orderedlist>
-
-  <listitem><para>Boot from the CD.</para></listitem>
-
-  <listitem><para>The CD contains a basic NixOS installation.  (It
-  also contains Memtest86+, useful if you want to test new hardware.)
-  When it’s finished booting, it should have detected most of your
-  hardware and brought up networking (check
-  <command>ifconfig</command>).  Networking is necessary for the
-  installer, since it will download lots of stuff (such as source
-  tarballs or Nixpkgs channel binaries).  It’s best if you have a DHCP
-  server on your network.  Otherwise configure networking manually
-  using <command>ifconfig</command>.</para></listitem>
-
-  <listitem><para>The NixOS manual is available on virtual console 8
-  (press Alt+F8 to access).</para></listitem>
-
-  <listitem><para>Login as <literal>root</literal> and the empty
-  password.</para></listitem>
-
-  <listitem><para>If you downloaded the graphical ISO image, you can
-  run <command>start display-manager</command> to start KDE.</para></listitem>
-
-  <listitem><para>The NixOS installer doesn’t do any partitioning or
-  formatting yet, so you need to that yourself.  Use the following
-  commands:
-
-  <itemizedlist>
-
-    <listitem><para>For partitioning:
-    <command>fdisk</command>.</para></listitem>
-
-    <listitem><para>For initialising Ext4 partitions:
-    <command>mkfs.ext4</command>.  It is recommended that you assign a
-    unique symbolic label to the file system using the option
-    <option>-L <replaceable>label</replaceable></option>, since this
-    makes the file system configuration independent from device
-    changes.  For example:
-
-<screen>
-$ mkfs.ext4 -L nixos /dev/sda1</screen>
-
-    </para></listitem>
-
-    <listitem><para>For creating swap partitions:
-    <command>mkswap</command>.  Again it’s recommended to assign a
-    label to the swap partition: <option>-L
-    <replaceable>label</replaceable></option>.</para></listitem>
-
-    <listitem><para>For creating LVM volumes, the LVM commands, e.g.,
-
-<screen>
-$ pvcreate /dev/sda1 /dev/sdb1
-$ vgcreate MyVolGroup /dev/sda1 /dev/sdb1
-$ lvcreate --size 2G --name bigdisk MyVolGroup
-$ lvcreate --size 1G --name smalldisk MyVolGroup</screen>
-
-    </para></listitem>
-
-    <listitem><para>For creating software RAID devices, use
-    <command>mdadm</command>.</para></listitem>
-
-  </itemizedlist>
-
-  </para></listitem>
-
-  <listitem><para>Mount the target file system on which NixOS should
-  be installed on <filename>/mnt</filename>, e.g.
-
-<screen>
-$ mount /dev/disk/by-label/nixos /mnt
-</screen>
-
-  </para></listitem>
-
-  <listitem><para>If your machine has a limited amount of memory, you
-  may want to activate swap devices now (<command>swapon
-  <replaceable>device</replaceable></command>).  The installer (or
-  rather, the build actions that it may spawn) may need quite a bit of
-  RAM, depending on your configuration.</para></listitem>
-
-  <listitem>
-
-    <para>You now need to create a file
-    <filename>/mnt/etc/nixos/configuration.nix</filename> that
-    specifies the intended configuration of the system.  This is
-    because NixOS has a <emphasis>declarative</emphasis> configuration
-    model: you create or edit a description of the desired
-    configuration of your system, and then NixOS takes care of making
-    it happen.  The syntax of the NixOS configuration file is
-    described in <xref linkend="sec-configuration-syntax"/>, while a
-    list of available configuration options appears in <xref
-    linkend="ch-options"/>.  A minimal example is shown in <xref
-    linkend="ex-config"/>.</para>
-
-    <para>The command <command>nixos-generate-config</command> can
-    generate an initial configuration file for you:
-
-<screen>
-$ nixos-generate-config --root /mnt</screen>
-
-    You should then edit
-    <filename>/mnt/etc/nixos/configuration.nix</filename> to suit your
-    needs:
-
-<screen>
-$ nano /mnt/etc/nixos/configuration.nix
-</screen>
-
-    The <command>vim</command> text editor is also available.</para>
-
-    <para>You <emphasis>must</emphasis> set the option
-    <option>boot.loader.grub.device</option> to specify on which disk
-    the GRUB boot loader is to be installed.  Without it, NixOS cannot
-    boot.</para>
-
-    <para>Another critical option is <option>fileSystems</option>,
-    specifying the file systems that need to be mounted by NixOS.
-    However, you typically don’t need to set it yourself, because
-    <command>nixos-generate-config</command> sets it automatically in
-    <filename>/mnt/etc/nixos/hardware-configuration.nix</filename>
-    from your currently mounted file systems.  (The configuration file
-    <filename>hardware-configuration.nix</filename> is included from
-    <filename>configuration.nix</filename> and will be overwritten by
-    future invocations of <command>nixos-generate-config</command>;
-    thus, you generally should not modify it.)</para>
-
-    <note><para>Depending on your hardware configuration or type of
-    file system, you may need to set the option
-    <option>boot.initrd.kernelModules</option> to include the kernel
-    modules that are necessary for mounting the root file system,
-    otherwise the installed system will not be able to boot.  (If this
-    happens, boot from the CD again, mount the target file system on
-    <filename>/mnt</filename>, fix
-    <filename>/mnt/etc/nixos/configuration.nix</filename> and rerun
-    <filename>nixos-install</filename>.)  In most cases,
-    <command>nixos-generate-config</command> will figure out the
-    required modules.</para></note>
-
-    <para>Examples of real-world NixOS configuration files can be
-    found at <link
-    xlink:href="https://nixos.org/repos/nix/configurations/trunk/"/>.</para>
-
-  </listitem>
-
-  <listitem><para>Do the installation:
-
-<screen>
-$ nixos-install</screen>
-
-    Cross fingers.  If this fails due to a temporary problem (such as
-    a network issue while downloading binaries from the NixOS binary
-    cache), you can just re-run <command>nixos-install</command>.
-    Otherwise, fix your <filename>configuration.nix</filename> and
-    then re-run <command>nixos-install</command>.</para>
-
-    <para>As the last step, <command>nixos-install</command> will ask
-    you to set the password for the <literal>root</literal> user, e.g.
-
-<screen>
-setting root password...
-Enter new UNIX password: ***
-Retype new UNIX password: ***
-</screen>
-
-    </para>
-
-  </listitem>
-
-  <listitem><para>If everything went well:
-
-<screen>
-$ reboot</screen>
-
-  </para></listitem>
-
-  <listitem>
-
-    <para>You should now be able to boot into the installed NixOS.
-    The GRUB boot menu shows a list of <emphasis>available
-    configurations</emphasis> (initially just one).  Every time you
-    change the NixOS configuration (see <xref
-    linkend="sec-changing-config" />), a new item appears in the menu.
-    This allows you to easily roll back to another configuration if
-    something goes wrong.</para>
-
-    <para>You should log in and change the <literal>root</literal>
-    password with <command>passwd</command>.</para>
-
-    <para>You’ll probably want to create some user accounts as well,
-    which can be done with <command>useradd</command>:
-
-<screen>
-$ useradd -c 'Eelco Dolstra' -m eelco
-$ passwd eelco</screen>
-
-    </para>
-
-    <para>You may also want to install some software.  For instance,
-
-<screen>
-$ nix-env -qa \*</screen>
-
-    shows what packages are available, and
-
-<screen>
-$ nix-env -i w3m</screen>
-
-    install the <literal>w3m</literal> browser.</para>
-
-  </listitem>
-
-</orderedlist>
-
-<para>To summarise, <xref linkend="ex-install-sequence" /> shows a
-typical sequence of commands for installing NixOS on an empty hard
-drive (here <filename>/dev/sda</filename>).  <xref linkend="ex-config"
-/> shows a corresponding configuration Nix expression.</para>
-
-<example xml:id='ex-install-sequence'><title>Commands for installing NixOS on <filename>/dev/sda</filename></title>
-<screen>
-$ fdisk /dev/sda # <lineannotation>(or whatever device you want to install on)</lineannotation>
-$ mkfs.ext4 -L nixos /dev/sda1
-$ mkswap -L swap /dev/sda2
-$ swapon /dev/sda2
-$ mount /dev/disk/by-label/nixos /mnt
-$ nixos-generate-config --root /mnt
-$ nano /mnt/etc/nixos/configuration.nix
-$ nixos-install
-$ reboot</screen>
-</example>
-
-<example xml:id='ex-config'><title>NixOS configuration</title>
-<screen>
-{ config, pkgs, ... }:
-
-{
-  imports =
-    [ # Include the results of the hardware scan.
-      ./hardware-configuration.nix
-    ];
-
-  boot.loader.grub.device = "/dev/sda";
-
-  # Note: setting fileSystems is generally not
-  # necessary, since nixos-generate-config figures them out
-  # automatically in hardware-configuration.nix.
-  #fileSystems."/".device = "/dev/disk/by-label/nixos";
-
-  # Enable the OpenSSH server.
-  services.sshd.enable = true;
-}</screen>
-</example>
-
-<section xml:id="sec-uefi-installation">
-
-<title>UEFI Installation</title>
-
-<para>NixOS can also be installed on UEFI systems.  The procedure
-is by and large the same as a BIOS installation, with the following
-changes:
-
-<itemizedlist>
-  <listitem>
-    <para>You should boot the live CD in UEFI mode (consult your
-    specific hardware's documentation for instructions). You may find
-    the <link
-    xlink:href="http://www.rodsbooks.com/refind">rEFInd
-    boot manager</link> useful.</para>
-  </listitem>
-  <listitem>
-    <para>Instead of <command>fdisk</command>, you should use
-    <command>gdisk</command> to partition your disks. You will need to
-    have a separate partition for <filename>/boot</filename> with
-    partition code EF00, and it should be formatted as a
-    <literal>vfat</literal> filesystem.</para>
-  </listitem>
-  <listitem>
-    <para>You must set <option>boot.loader.gummiboot.enable</option> to
-    <literal>true</literal>. <command>nixos-generate-config</command>
-    should do this automatically for new configurations when booted in
-    UEFI mode.</para>
-  </listitem>
-  <listitem>
-    <para>After having mounted your installation partition to
-    <code>/mnt</code>, you must mount the <code>boot</code> partition
-    to <code>/mnt/boot</code>.</para>
-  </listitem>
-  <listitem>
-    <para>You may want to look at the options starting with
-    <option>boot.loader.efi</option> and <option>boot.loader.gummiboot</option>
-    as well.</para>
-  </listitem>
-  <listitem>
-    <para>To see console messages during early boot, add <literal>"fbcon"</literal>
-    to your <option>boot.initrd.kernelModules</option>.</para>
-  </listitem>
-</itemizedlist>
-</para>
-
-</section>
-
-<section>
-
-<title xml:id="sec-booting-from-usb">Booting from a USB stick</title>
-
-<para>For systems without CD drive, the NixOS livecd can be booted from
-a usb stick. For non-UEFI installations,
-<link xlink:href="http://unetbootin.sourceforge.net/">unetbootin</link>
-will work. For UEFI installations, you should mount the ISO, copy its contents
-verbatim to your drive, then either:
-
-<itemizedlist>
-  <listitem>
-    <para>Change the label of the disk partition to the label of the ISO
-    (visible with the blkid command), or</para>
-  </listitem>
-  <listitem>
-    <para>Edit <filename>loader/entries/nixos-livecd.conf</filename> on the drive
-    and change the <literal>root=</literal> field in the <literal>options</literal>
-    line to point to your drive (see the documentation on <literal>root=</literal>
-    in <link xlink:href="https://www.kernel.org/doc/Documentation/kernel-parameters.txt">
-    the kernel documentation</link> for more details).</para>
-  </listitem>
-</itemizedlist>
-</para>
-</section>
-
-</section>
-
-
-<!--===============================================================-->
-
-<section xml:id="sec-changing-config">
-
-<title>Changing the configuration</title>
-
-<para>The file <filename>/etc/nixos/configuration.nix</filename>
-contains the current configuration of your machine.  Whenever you’ve
-changed something to that file, you should do
-
-<screen>
-$ nixos-rebuild switch</screen>
-
-to build the new configuration, make it the default configuration for
-booting, and try to realise the configuration in the running system
-(e.g., by restarting system services).</para>
-
-<warning><para>These commands must be executed as root, so you should
-either run them from a root shell or by prefixing them with
-<literal>sudo -i</literal>.</para></warning>
-
-<para>You can also do
-
-<screen>
-$ nixos-rebuild test</screen>
-
-to build the configuration and switch the running system to it, but
-without making it the boot default.  So if (say) the configuration
-locks up your machine, you can just reboot to get back to a working
-configuration.</para>
-
-<para>There is also
-
-<screen>
-$ nixos-rebuild boot</screen>
-
-to build the configuration and make it the boot default, but not
-switch to it now (so it will only take effect after the next
-reboot).</para>
-
-<para>You can make your configuration show up in a different submenu
-of the GRUB 2 boot screen by giving it a different <emphasis>profile
-name</emphasis>, e.g.
-
-<screen>
-$ nixos-rebuild switch -p test </screen>
-
-which causes the new configuration (and previous ones created using
-<literal>-p test</literal>) to show up in the GRUB submenu “NixOS -
-Profile 'test'”.  This can be useful to separate test configurations
-from “stable” configurations.</para>
-
-<para>Finally, you can do
-
-<screen>
-$ nixos-rebuild build</screen>
-
-to build the configuration but nothing more.  This is useful to see
-whether everything compiles cleanly.</para>
-
-<para>If you have a machine that supports hardware virtualisation, you
-can also test the new configuration in a sandbox by building and
-running a QEMU <emphasis>virtual machine</emphasis> that contains the
-desired configuration.  Just do
-
-<screen>
-$ nixos-rebuild build-vm
-$ ./result/bin/run-*-vm
-</screen>
-
-The VM does not have any data from your host system, so your existing
-user accounts and home directories will not be available.  You can
-forward ports on the host to the guest.  For instance, the following
-will forward host port 2222 to guest port 22 (SSH):
-
-<screen>
-$ QEMU_NET_OPTS="hostfwd=tcp::2222-:22" ./result/bin/run-*-vm
-</screen>
-
-allowing you to log in via SSH (assuming you have set the appropriate
-passwords or SSH authorized keys):
-
-<screen>
-$ ssh -p 2222 localhost
-</screen>
-
-</para>
-
-</section>
-
-
-<!--===============================================================-->
-
-<section xml:id="sec-upgrading">
-
-<title>Upgrading NixOS</title>
-
-<para>The best way to keep your NixOS installation up to date is to
-use one of the NixOS <emphasis>channels</emphasis>.  A channel is a
-Nix mechanism for distributing Nix expressions and associated
-binaries.  The NixOS channels are updated automatically from NixOS’s
-Git repository after certain tests have passed and all packages have
-been built.  These channels are:
-
-<itemizedlist>
-  <listitem>
-    <para>Stable channels, such as <literal
-    xlink:href="http://nixos.org/channels/nixos-14.04">nixos-14.04</literal>.
-    These only get conservative bug fixes and package upgrades.  For
-    instance, a channel update may cause the Linux kernel on your
-    system to be upgraded from 3.4.66 to 3.4.67 (a minor bug fix), but
-    not from 3.4.<replaceable>x</replaceable> to
-    3.11.<replaceable>x</replaceable> (a major change that has the
-    potential to break things).  Stable channels are generally
-    maintained until the next stable branch is created.</para>
-  </listitem>
-  <listitem>
-    <para>The unstable channel, <literal
-    xlink:href="http://nixos.org/channels/nixos-unstable">nixos-unstable</literal>.
-    This corresponds to NixOS’s main development branch, and may thus
-    see radical changes between channel updates.  It’s not recommended
-    for production systems.</para>
-  </listitem>
-</itemizedlist>
-
-To see what channels are available, go to <link
-xlink:href="http://nixos.org/channels"/>.  (Note that the URIs of the
-various channels redirect to a directory that contains the channel’s
-latest version and includes ISO images and VirtualBox
-appliances.)</para>
-
-<para>When you first install NixOS, you’re automatically subscribed to
-the NixOS channel that corresponds to your installation source.   For
-instance, if you installed from a 14.04 ISO, you will be subscribed to
-the <literal>nixos-14.04</literal> channel.  To see which NixOS
-channel you’re subscribed to, run the following as root:
-
-<screen>
-$ nix-channel --list | grep nixos
-nixos https://nixos.org/channels/nixos-unstable
-</screen>
-
-To switch to a different NixOS channel, do
-
-<screen>
-$ nix-channel --add http://nixos.org/channels/<replaceable>channel-name</replaceable> nixos
-</screen>
-
-(Be sure to include the <literal>nixos</literal> parameter at the
-end.)  For instance, to use the NixOS 14.04 stable channel:
-
-<screen>
-$ nix-channel --add http://nixos.org/channels/nixos-14.04 nixos
-</screen>
-
-But it you want to live on the bleeding edge:
-
-<screen>
-$ nix-channel --add http://nixos.org/channels/nixos-unstable nixos
-</screen>
-
-</para>
-
-<para>You can then upgrade NixOS to the latest version in your chosen
-channel by running
-
-<screen>
-$ nixos-rebuild switch --upgrade
-</screen>
-
-which is equivalent to the more verbose <literal>nix-channel --update
-nixos; nixos-rebuild switch</literal>.</para>
-
-<warning><para>It is generally safe to switch back and forth between
-channels.  The only exception is that a newer NixOS may also have a
-newer Nix version, which may involve an upgrade of Nix’s database
-schema.  This cannot be undone easily, so in that case you will not be
-able to go back to your original channel.</para></warning>
-
-</section>
-
-</chapter>
diff --git a/nixos/doc/manual/installation/changing_config.xml b/nixos/doc/manual/installation/changing_config.xml
new file mode 100644
index 000000000000..a5f23f2600e1
--- /dev/null
+++ b/nixos/doc/manual/installation/changing_config.xml
@@ -0,0 +1,90 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    version="5.0"
+    xml:id="sec-changing-config">
+    
+    <title>Changing the configuration</title>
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
\ No newline at end of file
diff --git a/nixos/doc/manual/installation/installation.xml b/nixos/doc/manual/installation/installation.xml
new file mode 100644
index 000000000000..9087c22a7f83
--- /dev/null
+++ b/nixos/doc/manual/installation/installation.xml
@@ -0,0 +1,17 @@
+<part xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xmlns:xi="http://www.w3.org/2001/XInclude"
+         version="5.0"
+         xml:id="ch-installation">
+
+  <title>Installation</title>
+  
+  <partintro>
+         <para>This section describes how to obtain, install, and configure NixOS for first-time use.</para>
+  </partintro>
+  
+  <xi:include href="obtaining.xml" />
+  <xi:include href="installing.xml" />
+  <xi:include href="changing_config.xml" />
+  <xi:include href="upgrading.xml" />
+</part>
diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
new file mode 100644
index 000000000000..5a08379334c2
--- /dev/null
+++ b/nixos/doc/manual/installation/installing.xml
@@ -0,0 +1,264 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+            xmlns:xlink="http://www.w3.org/1999/xlink"
+            xmlns:xi="http://www.w3.org/2001/XInclude"
+            version="5.0"
+            xml:id="sec-installation">
+
+  <title>Installing NixOS</title>
+  
+<orderedlist>
+
+  <listitem><para>Boot from the CD.</para></listitem>
+
+  <listitem><para>The CD contains a basic NixOS installation.  (It
+  also contains Memtest86+, useful if you want to test new hardware.)
+  When it’s finished booting, it should have detected most of your
+  hardware and brought up networking (check
+  <command>ifconfig</command>).  Networking is necessary for the
+  installer, since it will download lots of stuff (such as source
+  tarballs or Nixpkgs channel binaries).  It’s best if you have a DHCP
+  server on your network.  Otherwise configure networking manually
+  using <command>ifconfig</command>.</para></listitem>
+
+  <listitem><para>The NixOS manual is available on virtual console 8
+  (press Alt+F8 to access).</para></listitem>
+
+  <listitem><para>Login as <literal>root</literal> and the empty
+  password.</para></listitem>
+
+  <listitem><para>If you downloaded the graphical ISO image, you can
+  run <command>start display-manager</command> to start KDE.</para></listitem>
+
+  <listitem><para>The NixOS installer doesn’t do any partitioning or
+  formatting yet, so you need to that yourself.  Use the following
+  commands:
+
+  <itemizedlist>
+
+    <listitem><para>For partitioning:
+    <command>fdisk</command>.</para></listitem>
+
+    <listitem><para>For initialising Ext4 partitions:
+    <command>mkfs.ext4</command>.  It is recommended that you assign a
+    unique symbolic label to the file system using the option
+    <option>-L <replaceable>label</replaceable></option>, since this
+    makes the file system configuration independent from device
+    changes.  For example:
+
+<screen>
+$ mkfs.ext4 -L nixos /dev/sda1</screen>
+
+    </para></listitem>
+
+    <listitem><para>For creating swap partitions:
+    <command>mkswap</command>.  Again it’s recommended to assign a
+    label to the swap partition: <option>-L
+    <replaceable>label</replaceable></option>.</para></listitem>
+
+    <listitem><para>For creating LVM volumes, the LVM commands, e.g.,
+
+<screen>
+$ pvcreate /dev/sda1 /dev/sdb1
+$ vgcreate MyVolGroup /dev/sda1 /dev/sdb1
+$ lvcreate --size 2G --name bigdisk MyVolGroup
+$ lvcreate --size 1G --name smalldisk MyVolGroup</screen>
+
+    </para></listitem>
+
+    <listitem><para>For creating software RAID devices, use
+    <command>mdadm</command>.</para></listitem>
+
+  </itemizedlist>
+
+  </para></listitem>
+
+  <listitem><para>Mount the target file system on which NixOS should
+  be installed on <filename>/mnt</filename>, e.g.
+
+<screen>
+$ mount /dev/disk/by-label/nixos /mnt
+</screen>
+
+  </para></listitem>
+
+  <listitem><para>If your machine has a limited amount of memory, you
+  may want to activate swap devices now (<command>swapon
+  <replaceable>device</replaceable></command>).  The installer (or
+  rather, the build actions that it may spawn) may need quite a bit of
+  RAM, depending on your configuration.</para></listitem>
+
+  <listitem>
+
+    <para>You now need to create a file
+    <filename>/mnt/etc/nixos/configuration.nix</filename> that
+    specifies the intended configuration of the system.  This is
+    because NixOS has a <emphasis>declarative</emphasis> configuration
+    model: you create or edit a description of the desired
+    configuration of your system, and then NixOS takes care of making
+    it happen.  The syntax of the NixOS configuration file is
+    described in <xref linkend="sec-configuration-syntax"/>, while a
+    list of available configuration options appears in <xref
+    linkend="ch-options"/>.  A minimal example is shown in <xref
+    linkend="ex-config"/>.</para>
+
+    <para>The command <command>nixos-generate-config</command> can
+    generate an initial configuration file for you:
+
+<screen>
+$ nixos-generate-config --root /mnt</screen>
+
+    You should then edit
+    <filename>/mnt/etc/nixos/configuration.nix</filename> to suit your
+    needs:
+
+<screen>
+$ nano /mnt/etc/nixos/configuration.nix
+</screen>
+
+    The <command>vim</command> text editor is also available.</para>
+
+    <para>You <emphasis>must</emphasis> set the option
+    <option>boot.loader.grub.device</option> to specify on which disk
+    the GRUB boot loader is to be installed.  Without it, NixOS cannot
+    boot.</para>
+
+    <para>Another critical option is <option>fileSystems</option>,
+    specifying the file systems that need to be mounted by NixOS.
+    However, you typically don’t need to set it yourself, because
+    <command>nixos-generate-config</command> sets it automatically in
+    <filename>/mnt/etc/nixos/hardware-configuration.nix</filename>
+    from your currently mounted file systems.  (The configuration file
+    <filename>hardware-configuration.nix</filename> is included from
+    <filename>configuration.nix</filename> and will be overwritten by
+    future invocations of <command>nixos-generate-config</command>;
+    thus, you generally should not modify it.)</para>
+
+    <note><para>Depending on your hardware configuration or type of
+    file system, you may need to set the option
+    <option>boot.initrd.kernelModules</option> to include the kernel
+    modules that are necessary for mounting the root file system,
+    otherwise the installed system will not be able to boot.  (If this
+    happens, boot from the CD again, mount the target file system on
+    <filename>/mnt</filename>, fix
+    <filename>/mnt/etc/nixos/configuration.nix</filename> and rerun
+    <filename>nixos-install</filename>.)  In most cases,
+    <command>nixos-generate-config</command> will figure out the
+    required modules.</para></note>
+
+    <para>Examples of real-world NixOS configuration files can be
+    found at <link
+    xlink:href="https://nixos.org/repos/nix/configurations/trunk/"/>.</para>
+
+  </listitem>
+
+  <listitem><para>Do the installation:
+
+<screen>
+$ nixos-install</screen>
+
+    Cross fingers.  If this fails due to a temporary problem (such as
+    a network issue while downloading binaries from the NixOS binary
+    cache), you can just re-run <command>nixos-install</command>.
+    Otherwise, fix your <filename>configuration.nix</filename> and
+    then re-run <command>nixos-install</command>.</para>
+
+    <para>As the last step, <command>nixos-install</command> will ask
+    you to set the password for the <literal>root</literal> user, e.g.
+
+<screen>
+setting root password...
+Enter new UNIX password: ***
+Retype new UNIX password: ***
+</screen>
+
+    </para>
+
+  </listitem>
+
+  <listitem><para>If everything went well:
+
+<screen>
+$ reboot</screen>
+
+  </para></listitem>
+
+  <listitem>
+
+    <para>You should now be able to boot into the installed NixOS. The GRUB boot menu shows a list
+                of <emphasis>available configurations</emphasis> (initially just one). Every time
+                you change the NixOS configuration (see<link linkend="sec-changing-config">Changing
+                    Configuration</link> ), a new item appears in the menu. This allows you to
+                easily roll back to another configuration if something goes wrong.</para>
+
+    <para>You should log in and change the <literal>root</literal>
+    password with <command>passwd</command>.</para>
+
+    <para>You’ll probably want to create some user accounts as well,
+    which can be done with <command>useradd</command>:
+
+<screen>
+$ useradd -c 'Eelco Dolstra' -m eelco
+$ passwd eelco</screen>
+
+    </para>
+
+    <para>You may also want to install some software.  For instance,
+
+<screen>
+$ nix-env -qa \*</screen>
+
+    shows what packages are available, and
+
+<screen>
+$ nix-env -i w3m</screen>
+
+    install the <literal>w3m</literal> browser.</para>
+
+  </listitem>
+
+</orderedlist>
+
+<para>To summarise, <xref linkend="ex-install-sequence" /> shows a
+typical sequence of commands for installing NixOS on an empty hard
+drive (here <filename>/dev/sda</filename>).  <xref linkend="ex-config"
+/> shows a corresponding configuration Nix expression.</para>
+
+<example xml:id='ex-install-sequence'><title>Commands for installing NixOS on <filename>/dev/sda</filename></title>
+<screen>
+$ fdisk /dev/sda # <lineannotation>(or whatever device you want to install on)</lineannotation>
+$ mkfs.ext4 -L nixos /dev/sda1
+$ mkswap -L swap /dev/sda2
+$ swapon /dev/sda2
+$ mount /dev/disk/by-label/nixos /mnt
+$ nixos-generate-config --root /mnt
+$ nano /mnt/etc/nixos/configuration.nix
+$ nixos-install
+$ reboot</screen>
+</example>
+
+<example xml:id='ex-config'><title>NixOS configuration</title>
+<screen>
+{ config, pkgs, ... }:
+
+{
+  imports =
+    [ # Include the results of the hardware scan.
+      ./hardware-configuration.nix
+    ];
+
+  boot.loader.grub.device = "/dev/sda";
+
+  # Note: setting fileSystems is generally not
+  # necessary, since nixos-generate-config figures them out
+  # automatically in hardware-configuration.nix.
+  #fileSystems."/".device = "/dev/disk/by-label/nixos";
+
+  # Enable the OpenSSH server.
+  services.sshd.enable = true;
+}</screen>
+</example>
+
+<xi:include href="installing_UEFI.xml" />
+<xi:include href="installing_USB.xml" />
+
+</chapter>
diff --git a/nixos/doc/manual/installation/installing_UEFI.xml b/nixos/doc/manual/installation/installing_UEFI.xml
new file mode 100644
index 000000000000..de90291cec98
--- /dev/null
+++ b/nixos/doc/manual/installation/installing_UEFI.xml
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
diff --git a/nixos/doc/manual/installation/installing_USB.xml b/nixos/doc/manual/installation/installing_USB.xml
new file mode 100644
index 000000000000..99cfe081efed
--- /dev/null
+++ b/nixos/doc/manual/installation/installing_USB.xml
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
diff --git a/nixos/doc/manual/installation/obtaining.xml b/nixos/doc/manual/installation/obtaining.xml
new file mode 100644
index 000000000000..2b14b15f5cd4
--- /dev/null
+++ b/nixos/doc/manual/installation/obtaining.xml
@@ -0,0 +1,44 @@
+<chapter    xmlns="http://docbook.org/ns/docbook"
+            xmlns:xlink="http://www.w3.org/1999/xlink"
+            xmlns:xi="http://www.w3.org/2001/XInclude"
+            version="5.0"
+            xml:id="sec-obtaining">
+    
+<title>Obtaining NixOS</title>
+    
+<para>NixOS ISO images can be downloaded from the <link
+        xlink:href="http://nixos.org/nixos/download.html">NixOS
+        homepage</link>.  These can be burned onto a CD.  It is also possible
+        to copy them onto a USB stick and install NixOS from there.  For
+        details, see the <link
+            xlink:href="https://nixos.org/wiki/Installing_NixOS_from_a_USB_stick">NixOS
+            Wiki</link>.</para>
+    
+<para>As an alternative to installing NixOS yourself, you can get a
+        running NixOS system through several other means:
+        
+        <itemizedlist>
+            <listitem>
+                <para>Using virtual appliances in Open Virtualization Format (OVF)
+                    that can be imported into VirtualBox.  These are available from
+                    the <link xlink:href="http://nixos.org/nixos/download.html">NixOS
+                        homepage</link>.</para>
+            </listitem>
+            <listitem>
+                <para>Using AMIs for Amazon’s EC2.  To find one for your region
+                    and instance type, please refer to the <link
+                        xlink:href="https://github.com/NixOS/nixops/blob/master/nix/ec2-amis.nix">list
+                        of most recent AMIs</link>.</para>
+            </listitem>
+            <listitem>
+                <para>Using NixOps, the NixOS-based cloud deployment tool, which
+                    allows you to provision VirtualBox and EC2 NixOS instances from
+                    declarative specifications.  Check out the <link
+                        xlink:href="https://github.com/NixOS/nixops">NixOps
+                        homepage</link> for details.</para>
+            </listitem>
+        </itemizedlist>
+        
+    </para>
+    
+</chapter>
diff --git a/nixos/doc/manual/installation/upgrading.xml b/nixos/doc/manual/installation/upgrading.xml
new file mode 100644
index 000000000000..96642e61e1f1
--- /dev/null
+++ b/nixos/doc/manual/installation/upgrading.xml
@@ -0,0 +1,90 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+    xmlns:xlink="http://www.w3.org/1999/xlink"
+    version="5.0"
+    xml:id="sec-upgrading">
+    
+    <title>Upgrading NixOS</title>
+    
+    <para>The best way to keep your NixOS installation up to date is to
+        use one of the NixOS <emphasis>channels</emphasis>.  A channel is a
+        Nix mechanism for distributing Nix expressions and associated
+        binaries.  The NixOS channels are updated automatically from NixOS’s
+        Git repository after certain tests have passed and all packages have
+        been built.  These channels are:
+        
+        <itemizedlist>
+            <listitem>
+                <para>Stable channels, such as <literal
+                    xlink:href="http://nixos.org/channels/nixos-14.04">nixos-14.04</literal>.
+                    These only get conservative bug fixes and package upgrades.  For
+                    instance, a channel update may cause the Linux kernel on your
+                    system to be upgraded from 3.4.66 to 3.4.67 (a minor bug fix), but
+                    not from 3.4.<replaceable>x</replaceable> to
+                    3.11.<replaceable>x</replaceable> (a major change that has the
+                    potential to break things).  Stable channels are generally
+                    maintained until the next stable branch is created.</para>
+            </listitem>
+            <listitem>
+                <para>The unstable channel, <literal
+                    xlink:href="http://nixos.org/channels/nixos-unstable">nixos-unstable</literal>.
+                    This corresponds to NixOS’s main development branch, and may thus
+                    see radical changes between channel updates.  It’s not recommended
+                    for production systems.</para>
+            </listitem>
+        </itemizedlist>
+        
+        To see what channels are available, go to <link
+            xlink:href="http://nixos.org/channels"/>.  (Note that the URIs of the
+        various channels redirect to a directory that contains the channel’s
+        latest version and includes ISO images and VirtualBox
+        appliances.)</para>
+    
+    <para>When you first install NixOS, you’re automatically subscribed to
+        the NixOS channel that corresponds to your installation source.   For
+        instance, if you installed from a 14.04 ISO, you will be subscribed to
+        the <literal>nixos-14.04</literal> channel.  To see which NixOS
+        channel you’re subscribed to, run the following as root:
+        
+        <screen>
+$ nix-channel --list | grep nixos
+nixos https://nixos.org/channels/nixos-unstable
+</screen>
+        
+        To switch to a different NixOS channel, do
+        
+        <screen>
+$ nix-channel --add http://nixos.org/channels/<replaceable>channel-name</replaceable> nixos
+</screen>
+        
+        (Be sure to include the <literal>nixos</literal> parameter at the
+        end.)  For instance, to use the NixOS 14.04 stable channel:
+        
+        <screen>
+$ nix-channel --add http://nixos.org/channels/nixos-14.04 nixos
+</screen>
+        
+        But it you want to live on the bleeding edge:
+        
+        <screen>
+$ nix-channel --add http://nixos.org/channels/nixos-unstable nixos
+</screen>
+        
+    </para>
+    
+    <para>You can then upgrade NixOS to the latest version in your chosen
+        channel by running
+        
+        <screen>
+$ nixos-rebuild switch --upgrade
+</screen>
+        
+        which is equivalent to the more verbose <literal>nix-channel --update
+            nixos; nixos-rebuild switch</literal>.</para>
+    
+    <warning><para>It is generally safe to switch back and forth between
+        channels.  The only exception is that a newer NixOS may also have a
+        newer Nix version, which may involve an upgrade of Nix’s database
+        schema.  This cannot be undone easily, so in that case you will not be
+        able to go back to your original channel.</para></warning>
+    
+</chapter>
diff --git a/nixos/doc/manual/manual.xml b/nixos/doc/manual/manual.xml
index f51a04cdf25b..7a46bf00a654 100644
--- a/nixos/doc/manual/manual.xml
+++ b/nixos/doc/manual/manual.xml
@@ -1,15 +1,14 @@
 <book xmlns="http://docbook.org/ns/docbook"
       xmlns:xlink="http://www.w3.org/1999/xlink"
-      xmlns:xi="http://www.w3.org/2001/XInclude">
-
+      xmlns:xi="http://www.w3.org/2001/XInclude"
+      version="5.0"
+      xml:id="NixOSManual">
+  
   <info>
-
     <title>NixOS Manual</title>
     <subtitle>Version <xi:include href="version" parse="text" /></subtitle>
-
   </info>
 
-
   <preface>
     <title>Preface</title>
 
@@ -29,9 +28,8 @@
 
   </preface>
 
-
-  <xi:include href="installation.xml" />
-  <xi:include href="configuration.xml" />
+  <xi:include href="installation/installation.xml" />
+  <xi:include href="configuration/configuration.xml" />
   <xi:include href="running.xml" />
   <!-- <xi:include href="userconfiguration.xml" /> -->
   <xi:include href="troubleshooting.xml" />
