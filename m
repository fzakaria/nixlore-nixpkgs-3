From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen: xen-bridge serves invalid netmask
Date: Wed, 26 Oct 2016 10:01:58 +0000
Message-ID: <19883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19883
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The xen-bridge.service serves an invalid netmask over DHCP to VMs.
### Steps to reproduce

Start with a NixOS host with Xen dom0 enabled using the following option in `/etc/nixos/configuration.nix`.

```
virtualisation.xen.enable = true;
```

By default, the VMs’ network controllers will be connected to a bridge `xenbr0` set up by the xen-bridge.service. The network on `xenbr0` is set to `172.16.0.0/16`, but the VMs set up their networks as `172.16.0.0/12`.
### Analysis

The VMs get their networks configured using DHCP, through dnsmasq running on dom0. Looking at the DHCP exchange using `tcpdump` reveals that the netmask sent to the clients (VMs) is `172.16.0.0` instead of `255.255.0.0`, as DHCP option 1 (shown below).

```
Subnet-Mask Option 1, length 4: 172.16.0.0
```

The DHCP client on the VM side is likely ignoring the invalid netmask, and guessing a `/12` netmask instead.

The problem can be fixed by removing the wrong netmask from the dnsmasq configuration file. Then, dnsmasq will infer the correct netmask by looking at how xenbr0 is configured.

Will submit a PR.
## Technical details
- System: `17.03.git.28aa92d (Gorilla)`
- Nix version: `nix-env (Nix) 1.11.4`
- Nixpkgs version: `"17.03.git.28aa92d"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19883
