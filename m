From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.nat - can't access services on the NAT box host
Date: Fri, 20 Dec 2019 23:03:46 +0000
Message-ID: <76115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76115
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have a bit of a NAT scenario that doesn't work. Either due to a bug in the scripted NAT setup or due to gaps in my understanding/expectations here.

* Physical Network: 192.168.1.0/24.
* Gateway is 192.168.1.1.
* Clients:
  * `xeep`: 192.168.1.35
  * `denon_receiver`: 192.168.1.112

I have a WG interface configured to live on 192.168.2.1. It has two clients. The clients connect fine.

wg_client0 can (when forcing ALL connections through the VPN via Android 10) access: the Internet, other LAN devices (aka, the denon receiver). **But NOT services on the WG host itself 192.168.1.35**.

I have Home-Assistant running, for example, but the same thing happens when I try to just start python3. In both cases I've confirmed they're listening on all interfaces.

```
networking.nat = {
  enable = true;
  internalInterfaces = [ "wg0" ];
  externalInterface = "eth0";
}
```

I've also tried with `forwardPorts` like so ....
```
networking.nat.forwardPorts = [
  { destination="127.0.0.1:8123"; proto="tcp"; sourcePort=8123; }
];
```

But no matter what I do I can't access services on the NAT host.

Additional problems: I have limited experience with iptables (and what I have came from lots of reading last night), and I'm not even sure what level of support there is for this. But I can't imagine I'm the only one trying to run an additional accessible service on a VPN host/gateway.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76115
