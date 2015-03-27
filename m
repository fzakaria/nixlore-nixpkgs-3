From: "Nikita Mikhailov" <nslqqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] doc: explicitly set language for several snippets
Date: Fri, 27 Mar 2015 18:03:27 +0000
Message-ID: <7034.patch.dfb974b5cb7a@nixpkgs.nixlore.dev>
In-Reply-To: <7034@nixpkgs.nixlore.dev>
References: <7034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7034/commits/dfb974b5cb7a61ae4036c8b32b7afa0ffffe5c6a
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/ad-hoc-network-config.xml | 2 +-
 nixos/doc/manual/configuration/config-file.xml           | 6 +++---
 nixos/doc/manual/configuration/linux-kernel.xml          | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/configuration/ad-hoc-network-config.xml b/nixos/doc/manual/configuration/ad-hoc-network-config.xml
index 26a572ba1fb5..5d5bfeb82b36 100644
--- a/nixos/doc/manual/configuration/ad-hoc-network-config.xml
+++ b/nixos/doc/manual/configuration/ad-hoc-network-config.xml
@@ -12,7 +12,7 @@ shell commands to be run at the end of
 network configuration not covered by the existing NixOS modules.  For
 instance, to statically configure an IPv6 address:
 
-<programlisting>
+<programlisting role="nix">
 networking.localCommands =
   ''
     ip -6 addr add 2001:610:685:1::1/64 dev eth0
diff --git a/nixos/doc/manual/configuration/config-file.xml b/nixos/doc/manual/configuration/config-file.xml
index c5ee5a13f5e9..cdba3baafbbe 100644
--- a/nixos/doc/manual/configuration/config-file.xml
+++ b/nixos/doc/manual/configuration/config-file.xml
@@ -8,7 +8,7 @@
 
 <para>The NixOS configuration file generally looks like this:
 
-<programlisting>
+<programlisting role="nix">
 { config, pkgs, ... }:
 
 { <replaceable>option definitions</replaceable>
@@ -98,7 +98,7 @@ networking.hostName = "dexter";
       <para>Multi-line strings can be enclosed in <emphasis>double
       single quotes</emphasis>, e.g.
 
-<programlisting>
+<programlisting role="nix">
 networking.extraHosts =
   ''
     127.0.0.2 other-localhost
@@ -133,7 +133,7 @@ networking.firewall.allowPing = false;
     <listitem>
       <para>For example,
 
-<programlisting>
+<programlisting role="nix">
 boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 60;
 </programlisting>
 
diff --git a/nixos/doc/manual/configuration/linux-kernel.xml b/nixos/doc/manual/configuration/linux-kernel.xml
index ffd7b354efe1..a6cdf0e89ff4 100644
--- a/nixos/doc/manual/configuration/linux-kernel.xml
+++ b/nixos/doc/manual/configuration/linux-kernel.xml
@@ -60,7 +60,7 @@ to the initial ramdisk.</para>
 
 <para>Kernel runtime parameters can be set through
 <option>boot.kernel.sysctl</option>, e.g.
-<programlisting>
+<programlisting role="nix">
 boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 120;
 </programlisting>
 sets the kernel’s TCP keepalive time to 120 seconds.  To see the
