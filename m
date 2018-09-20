From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Container forwardPorts get filtered
Date: Thu, 20 Sep 2018 13:15:07 +0000
Message-ID: <46975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46975
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

```
  containers.sshtest = {
    autoStart = true;
    privateNetwork = true;
    hostAddress = "192.168.20.10";
    localAddress = "192.168.20.11";
    forwardPorts = [ { protocol = "tcp"; hostPort = 25; containerPort = 22; } ];
    config =
    { config, pkgs, ... }:
    {
      services.openssh.enable = true;
    };
  };

  networking = {
    nat.enable = true;
    nat.internalInterfaces = ["ve-+"];
    nat.externalInterface = "enp7s0";
    firewall.enable = false;
  };
```
$ nmap sshtest -p 22
22/tcp open  ssh

$  nmap 192.168.1.110 -p 25
25/tcp filtered smtp

Why does the firewall prevent access onto the service? Why does forwardPort configuration not setup the system that it actually does forward the port?

I think that is a bug if that is a feature I would say it's a bug in the documentation.

with nat.enable = false; it's the same result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46975
