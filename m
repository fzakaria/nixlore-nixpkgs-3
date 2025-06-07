From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos forwardports not working for me
Date: Sat, 07 Jun 2025 19:28:00 +0000
Message-ID: <28721.c2952918380@nixpkgs.nixlore.dev>
In-Reply-To: <28721@nixpkgs.nixlore.dev>
References: <28721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28721#issuecomment-2952918380
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, no workie.

```nix
  boot.kernel.sysctl = {
    "net.ipv4.conf.enp3s0.forwarding" = 1;
  };

  networking = {
    firewall.extraCommands = ''
      iptables -A PREROUTING -t nat -i enp3s0 -p TCP --dport 445 -j REDIRECT --to-port 445
      iptables -A PREROUTING -t nat -i enp3s0 -p TCP --dport 139 -j REDIRECT --to-port 139
      iptables -A PREROUTING -t nat -i enp3s0 -p UDP --dport 137 -j REDIRECT --to-port 137
      iptables -A PREROUTING -t nat -i enp3s0 -p UDP --dport 138 -j REDIRECT --to-port 138
    '';
  };

  networking.firewall.allowedTCPPorts = [
    445 139 # smb
  ];

  networking.firewall.allowedUDPPorts = [
    137 138 # smb
  ];

```

The ports are open on the VM IP when seen from the host, but not when I try to connect to it via the host computer.

I also tried with all the `networking.nat` stuff set up alongside `networking.firewall.extraCommands`.

I tried adding `-d 192.168.122.134` to iptables to specify the destination computer (the VM), but that didn't seem to make a difference.

Hmm...

```fish
[I] rei@oden ~/sync/nixos (master) [1]> nmap 192.168.1.154 -Pn
Starting Nmap 7.97 ( https://nmap.org ) at 2025-06-07 12:21 -0700
Nmap scan report for ramen (192.168.1.154)
Host is up (0.00021s latency).
Not shown: 994 filtered tcp ports (no-response)
PORT     STATE  SERVICE
22/tcp   open   ssh
139/tcp  closed netbios-ssn
445/tcp  closed microsoft-ds
5432/tcp open   postgresql
7777/tcp open   cbt
8899/tcp open   ospf-lite

Nmap done: 1 IP address (1 host up) scanned in 4.83 seconds
[I] rei@oden ~/sync/nixos (master)> ssh ramen -- nix run nixpkgs#nmap -- 192.168.122.134 -Pn
Starting Nmap 7.97 ( https://nmap.org ) at 2025-06-07 12:21 -0700
Nmap scan report for 192.168.122.134
Host is up (0.00051s latency).
Not shown: 997 filtered tcp ports (no-response)
PORT    STATE SERVICE
135/tcp open  msrpc
139/tcp open  netbios-ssn
445/tcp open  microsoft-ds
```
