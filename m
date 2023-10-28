From: "dbrgn" <dbrgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with private networking + host's NAT enabled does not have external connectivity
Date: Sat, 28 Oct 2023 22:27:22 +0000
Message-ID: <72580.c1783933476@nixpkgs.nixlore.dev>
In-Reply-To: <72580@nixpkgs.nixlore.dev>
References: <72580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72580#issuecomment-1783933476
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a similar issue. I already used NAT (with nftables) on my system, so by [following the NixOS manual](https://nixos.org/manual/nixos/stable/#sec-container-networking) I updated my NAT rules using the wildcard:

```diff
   networking.nftables.enable = true;
   networking.firewall = {
     enable = true;
-    trustedInterfaces = [ "vlan10" "vlan20" "vlan30" ];
+    trustedInterfaces = [ "vlan10" "vlan20" "vlan30" "ve-+" ];
```

However, inside the container I did not have any access to the outside world:

```
$ nixos-container root-login nextcloud
[root@nextcloud:~]# ping 1.1.1.1
PING 1.1.1.1 (1.1.1.1) 56(84) bytes of data.
^C
--- 1.1.1.1 ping statistics ---
2 packets transmitted, 0 received, 100% packet loss, time 1047ms
```

I did not find any documentation of this "ve-+" wildcard syntax, so after a lot of debugging, I tried using the plain interface name instead:

```diff
   networking.nat = {
     enable = true;
     externalInterface = "wan";
-    internalInterfaces = [ "vlan10" "vlan20" "vlan30" "ve-+" ];
+    internalInterfaces = [ "vlan10" "vlan20" "vlan30" "ve-nextcloud" ];
   };
```

...and that seems to do the trick!

```
[root@nextcloud:~]# ping 1.1.1.1
PING 1.1.1.1 (1.1.1.1) 56(84) bytes of data.
64 bytes from 1.1.1.1: icmp_seq=1 ttl=54 time=1.37 ms
64 bytes from 1.1.1.1: icmp_seq=2 ttl=54 time=1.75 ms
```

From what I can tell, the `+` wildcard syntax is specific to iptables, and [nftables requires the use of `*` instead](https://unix.stackexchange.com/questions/606874/is-there-a-sort-of-wildcards-in-nftables). And yes, if I use `ve-*` as wildcard above, it works too! That seems like a crack in the abstraction (since the NAT module abstracts over both iptables and nftables, but the wildcard syntax is not abstracted).

I guess the best thing right now would be to update the NixOS manual with a note, right?
