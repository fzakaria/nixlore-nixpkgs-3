From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NAT module: allow hot rules replace after `nixos-rebuild switch`
Date: Mon, 30 May 2016 09:34:00 +0000
Message-ID: <15815.c222453285@nixpkgs.nixlore.dev>
In-Reply-To: <15815@nixpkgs.nixlore.dev>
References: <15815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15815#issuecomment-222453285
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I cannot confirm that reloading is working when firewall enabled. I'm using this declarative container for test:

```
{ config, pkgs, lib, ... }:
{
   networking.enableIPv6 = lib.mkForce false;

   containers.testnat2 =
     { privateNetwork = true;
       hostAddress = "192.168.101.1";
       localAddress = "192.168.101.12";

       config = 
         { networking.firewall.enable = true;
           networking.enableIPv6 = false;
           networking.nat.enable = true;
           networking.nat.forwardPorts = [
             { destination = "192.168.101.12:22"; sourcePort = 2023; }
           ];
           networking.nat.internalInterfaces = ["eth0"];
           networking.nat.externalInterface = "eth0";

           services.openssh.enable = true;
       };
     };
}
```

After I change `sourcePort = 2023;` to `sourcePort = 2025;` and run `nixos-rebuild switch && nixos-container update`, I see this in iptables:

```
[root@testnat2:~]# iptables -n -t nat -L
Chain PREROUTING (policy ACCEPT)
target     prot opt source               destination
nixos-nat-pre  all  --  0.0.0.0/0            0.0.0.0/0

Chain INPUT (policy ACCEPT)
target     prot opt source               destination

Chain OUTPUT (policy ACCEPT)
target     prot opt source               destination

Chain POSTROUTING (policy ACCEPT)
target     prot opt source               destination
nixos-nat-post  all  --  0.0.0.0/0            0.0.0.0/0

Chain nixos-nat-post (1 references)
target     prot opt source               destination
MASQUERADE  all  --  0.0.0.0/0            0.0.0.0/0            mark match 0x1

Chain nixos-nat-pre (1 references)
target     prot opt source               destination
MARK       all  --  0.0.0.0/0            0.0.0.0/0            MARK set 0x1
DNAT       tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:2023 to:192.168.101.12:22
```

This can be fixed by `systemd.services.firewall.wantedBy = [ "default.target" ];` too

> generic iptables.service

+1, it is kind of confusing for newbies that nat and firewall are same thing. Also, it would simplify switch to `nftables`. But I can't do that in nearest future, hence this PR
