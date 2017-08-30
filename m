From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos forwardports not working for me
Date: Wed, 30 Aug 2017 00:09:28 +0000
Message-ID: <28721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28721
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to expose ipfs web admin out over my local network, but when i try to forward the port to localhost where it is listening it doesn't seem to route anything to it. I have worked around the issue by having it listen to the specific interfact i wanted to access it on, but I wasn't sure why this didn't work. attached is my networking.nix file that configuration.nix addresses.
```
### Steps to reproduce
{ config, lib, pkgs, ... }:
{

  boot.kernel.sysctl = {
    "net.ipv4.conf.all.forwarding" = 1;
    "net.ipv4.conf.default.forwarding" = 1;
  };

  networking.nameservers = [ "127.0.0.1" "8.8.8.8" ];

  networking.nat = {
    enable = true;
    internalIPs = [ "192.168.2.0/24" "192.168.3.0/24" "192.168.4.0/24" ];
    internalInterfaces = [ "enp2s0" "enp3s0" "enp4s0" ];
    externalInterface = "eth0";
    forwardPorts = [
      { destination = "127.0.0.1"; sourcePort = 5001;}
    ];
  };

  networking.firewall = {
     enable = true;
     allowPing = true;
     trustedInterfaces = [ "lo" "enp2s0" "enp3s0" "enp4s0" "tinc.mavericks" ];
     checkReversePath = false;

     allowedTCPPorts = 
       [  22 # ssh
         655 # tinc
        4001 # ipfs
        5001 # ipfs
       ];
     allowedUDPPorts = 
       [
         655 # tinc
       ]; 
   };

  networking.interfaces = {
    eth0 = {
      useDHCP = true;
    };
    enp2s0 = {
      ipAddress = "192.168.2.1";
      prefixLength = 24;
    };
    enp3s0 = {
      ipAddress = "192.168.3.1";
      prefixLength = 24;
    };
    enp4s0 = {
      ipAddress = "192.168.4.1";
      prefixLength = 24;
    };

  };

}
```
## Technical details
```
#  nixos-version 
17.03.1769.da2159dafb (Gorilla)
# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.1769.da2159dafb"
# grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = false
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28721
