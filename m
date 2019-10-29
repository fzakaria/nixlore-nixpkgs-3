From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:26 +0000
Message-ID: <72244.patch.e2289be96bc5@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/e2289be96bc5f962f7a3d2e1c8775a78a8086295
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../administration/container-networking.org   | 47 +++++++++++++++
 .../administration/container-networking.xml   | 59 -------------------
 2 files changed, 47 insertions(+), 59 deletions(-)
 create mode 100644 nixos/doc/manual/administration/container-networking.org
 delete mode 100644 nixos/doc/manual/administration/container-networking.xml

diff --git a/nixos/doc/manual/administration/container-networking.org b/nixos/doc/manual/administration/container-networking.org
new file mode 100644
index 000000000000..99cf2c027cab
--- /dev/null
+++ b/nixos/doc/manual/administration/container-networking.org
@@ -0,0 +1,47 @@
+* Container Networking
+  :PROPERTIES:
+  :CUSTOM_ID: sec-container-networking
+  :END:
+
+When you create a container using =nixos-container create=, it gets it
+own private IPv4 address in the range =10.233.0.0/16=. You can get the
+container's IPv4 address as follows:
+
+#+BEGIN_EXAMPLE
+  # nixos-container show-ip foo
+  10.233.4.2
+
+  $ ping -c1 10.233.4.2
+  64 bytes from 10.233.4.2: icmp_seq=1 ttl=64 time=0.106 ms
+#+END_EXAMPLE
+
+Networking is implemented using a pair of virtual Ethernet devices. The
+network interface in the container is called =eth0=, while the matching
+interface in the host is called =ve-container-name= (e.g., =ve-foo=).
+The container has its own network namespace and the =CAP_NET_ADMIN=
+capability, so it can perform arbitrary network configuration such as
+setting up firewall rules, without affecting or having access to the
+host's network.
+
+By default, containers cannot talk to the outside network. If you want
+that, you should set up Network Address Translation (NAT) rules on the
+host to rewrite container traffic to use your external IP address. This
+can be accomplished using the following configuration on the host:
+
+#+BEGIN_EXAMPLE
+   = true;
+   = ["ve-+"];
+   = "eth0";
+#+END_EXAMPLE
+
+where =eth0= should be replaced with the desired external interface.
+Note that =ve-+= is a wildcard that matches all container interfaces.
+
+If you are using Network Manager, you need to explicitly prevent it from
+managing container interfaces:
+
+#+BEGIN_EXAMPLE
+  networking.networkmanager.unmanaged = [ "interface-name:ve-*" ];
+#+END_EXAMPLE
+
+You may need to restart your system for the changes to take effect.
diff --git a/nixos/doc/manual/administration/container-networking.xml b/nixos/doc/manual/administration/container-networking.xml
deleted file mode 100644
index 42486f01fe8c..000000000000
--- a/nixos/doc/manual/administration/container-networking.xml
+++ /dev/null
@@ -1,59 +0,0 @@
-<section  xmlns="http://docbook.org/ns/docbook"
-          xmlns:xlink="http://www.w3.org/1999/xlink"
-          xmlns:xi="http://www.w3.org/2001/XInclude"
-          version="5.0"
-          xml:id="sec-container-networking">
- <title>Container Networking</title>
-
- <para>
-  When you create a container using <literal>nixos-container create</literal>,
-  it gets it own private IPv4 address in the range
-  <literal>10.233.0.0/16</literal>. You can get the container’s IPv4 address
-  as follows:
-<screen>
-<prompt># </prompt>nixos-container show-ip foo
-10.233.4.2
-
-<prompt>$ </prompt>ping -c1 10.233.4.2
-64 bytes from 10.233.4.2: icmp_seq=1 ttl=64 time=0.106 ms
-</screen>
- </para>
-
- <para>
-  Networking is implemented using a pair of virtual Ethernet devices. The
-  network interface in the container is called <literal>eth0</literal>, while
-  the matching interface in the host is called
-  <literal>ve-<replaceable>container-name</replaceable></literal> (e.g.,
-  <literal>ve-foo</literal>). The container has its own network namespace and
-  the <literal>CAP_NET_ADMIN</literal> capability, so it can perform arbitrary
-  network configuration such as setting up firewall rules, without affecting or
-  having access to the host’s network.
- </para>
-
- <para>
-  By default, containers cannot talk to the outside network. If you want that,
-  you should set up Network Address Translation (NAT) rules on the host to
-  rewrite container traffic to use your external IP address. This can be
-  accomplished using the following configuration on the host:
-<programlisting>
-<xref linkend="opt-networking.nat.enable"/> = true;
-<xref linkend="opt-networking.nat.internalInterfaces"/> = ["ve-+"];
-<xref linkend="opt-networking.nat.externalInterface"/> = "eth0";
-</programlisting>
-  where <literal>eth0</literal> should be replaced with the desired external
-  interface. Note that <literal>ve-+</literal> is a wildcard that matches all
-  container interfaces.
- </para>
-
- <para>
-  If you are using Network Manager, you need to explicitly prevent it from
-  managing container interfaces:
-<programlisting>
-networking.networkmanager.unmanaged = [ "interface-name:ve-*" ];
-</programlisting>
- </para>
-
- <para>
-  You may need to restart your system for the changes to take effect.
- </para>
-</section>
