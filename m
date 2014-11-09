From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support IPv6 NAT and containers
Date: Sun, 09 Nov 2014 21:55:54 +0000
Message-ID: <4917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4917
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I was trying to setup IPv6 NixOS containers with NAT and port forwarding. I can successfully have such a setup for IPv4 with the following configuration:
``` nix
networking.nat.enable = true;
networking.nat.internalInterfaces = ["ve-+"];
networking.nat.externalInterface = "enp0s3";

containers.www = {
  config = { config, pkgs, ... }:
    {
      services.httpd.enable = true;
      services.httpd.adminAddr = "foo@bar.org";
    };

  privateNetwork = true;
  hostAddress = "192.168.100.1";
  localAddress = "192.168.100.2";
};

networking.firewall.extraCommands = ''
  iptables -t nat -A PREROUTING -i enp0s3 -p tcp --dport 80 -j DNAT --to-dest 192.168.100.2
'';
```
But there's nothing built-in for IPv6.

I worked around this with the following tweaks:
``` diff
--- a   2014-11-09 22:41:32.239866671 +0100
+++ b   2014-11-09 22:55:11.443186920 +0100
@@ -7,6 +7,12 @@
     {
       services.httpd.enable = true;
       services.httpd.adminAddr = "foo@bar.org";
+
+      networking.localCommands = ''
+        ip route add fc00::1 dev eth0
+        ip route add default via fc00::1
+        ip addr add fc00::2 dev eth0
+      '';
     };

   privateNetwork = true;
@@ -15,5 +21,11 @@
 };

 networking.firewall.extraCommands = ''
+  ip route add fc00::1 dev eth0
+  ip addr add fc00::2 dev eth0
+
+  echo 1 > /proc/sys/net/ipv6/conf/all/forwarding
+
   iptables -t nat -A PREROUTING -i enp0s3 -p tcp --dport 80 -j DNAT --to-dest 192.168.100.2
+  ip6tables -t nat -A PREROUTING -i enp0s3 -p tcp --dport 80 -j DNAT --to-dest fc00::2
 '';
```
While the container now have a local IPv6, and I can directly access its service via IPv6 from the host, the port forwarding rule is not working (the incoming TCP packets on IPv6 host port 80 are never answered).

After some investigation I discovered that the `networking.nat` configuration doesn't affect IPv6. I tried to setup IPv6 NAT manually with the following commands:
``` sh
ip6tables -t nat -A POSTROUTING -o enp0s3 -j MASQUERADE
ip6tables -A FORWARD -i enp0s3 -o ve-www -m state --state RELATED,ESTABLISHED -j ACCEPT
ip6tables -A FORWARD -i ve-www -o enp0s3 -j ACCEPT
```
But this doesn't solve the problem.

I tried a raw `systemd-nspawn` on Arch Linux, with the exact same IPv6 container/NAT configuration as above, and the port forwarding is working properly.

I don't know enough the NixOS internals to find out where is the problem… and the only thing I see with tcpdump is that all the SYN packets sent to the host IPv6 on port 80 are never answered.

I don't believe that's a firewall or kernel IPv6 configuration issue since `yes | ncat -kl <host-ipv6> 1337` works (from the client I can successfully `ncat <host-ipv6> 1337`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4917
