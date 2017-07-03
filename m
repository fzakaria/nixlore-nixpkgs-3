From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: What wrong with snat (nftables)?
Date: Mon, 03 Jul 2017 18:02:59 +0000
Message-ID: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Snat doesn't work with latest NixOS master branch. But works in Archlinux.
Archlinux has similar configuration.


### Steps to reproduce
1. Build server & client ISO image:
`nix-build -A config.system.build.isoImage -I nixos-config=./server.nix ./nixpkgs/nixos/default.nix`
`nix-build -A config.system.build.isoImage -I nixos-config=./client.nix ./nixpkgs/nixos/default.nix`
https://gist.github.com/MrSorcus/472f5ddaad28d01a92811c49d2f86398 (nix files)

2. Create virtual machines:

Server:
```
virt-install \          
--name NixOSVS05 \
--ram 1024 \
--vcpus 1 \
--cdrom /tmp/nixos_05.iso \
--os-type linux \
--nodisks \
--network bridge=br0 \
--graphics vnc,password='ABCDE',port=5905,listen=2a01:4f8:xx:xx::36 \
--autostart \
--noautoconsole
```
Client:
```
virt-install \          
--name NixOSVS10 \
--ram 1024 \
--vcpus 1 \
--cdrom /tmp/nixos_10.iso \
--os-type linux \
--nodisks \
--network bridge=br0 \
--graphics vnc,password='ABCDE',port=5910,listen=2a01:4f8:xx:xx::36 \
--autostart \
--noautoconsole
```
4. Ping 2001:19f0:7400:87a2::64 (https://ipv6.net/ for example)

5. SNAT doesn't work correctly. See logs:
https://gist.github.com/MrSorcus/d45df56e62741719fbbcd2919505abc9 - logs (nft monitor trace, ip a, ip -6 route, route -6, tshark)
https://gist.github.com/MrSorcus/1e912bfadc0662f40852d9ea0f3ebc83 - compare /proc/config.gz from NixOS and Archlinux.

## Technical details

* System: 17.09.git.d4fbb47 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.09.git.d4fbb47"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27093
