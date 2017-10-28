From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [NixOS] systemd-networkd-wait-online.service fails with bridge interfaces configured
Date: Sat, 28 Oct 2017 16:54:35 +0000
Message-ID: <30904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30904
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This issue is related to https://github.com/systemd/systemd/issues/2154

Systemd configured bridge make `systemd-networkd-wait-online.service` fail because the participating interfaces remain in `configuring` state for ever (and the unit times out).

In NixOS, this is particularly troubling has it make nixos-rebuild fail (because the unit remains in failed state). Also, this unit provide the `network-online.target` which is critical for starting network services (e.g. sshd).

A workaround for this is to add `--ignore` flags to `${config.systemd.package}/lib/systemd/systemd-networkd-wait-online` with interfaces that participate in a bridge (using contents of `networking.bridges` for example or filtering interfaces that contain `Bridge=` network directive in `systemd.networks`)

### Steps to reproduce
1. Configure nixos to use systemd-networkd `networking.useNetworkd = true;`
1. Declare bridge in `networking.bridges`
1. Execute `nixos-rebuild switch` and see report about failed unit


## Technical details

* System: NixOS 17.09.1756.c99239bca0 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1756.c99239bca0"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30904
