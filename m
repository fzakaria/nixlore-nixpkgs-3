From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_5_0 not working even through it appears with nix search
Date: Sun, 30 Jun 2019 13:20:51 +0000
Message-ID: <63951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63951
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Even through 
```
nix search linuxPackages_5_0
* nixpkgs.linuxPackages_5_0.acpi_call (acpi-call-5.0.21)
  A module allowing arbitrary ACPI calls; use case: hybrid video

* nixpkgs.linuxPackages_5_0.amdgpu-pro (amdgpu-pro-17.40-5.0.21)
  AMDGPU-PRO drivers

* nixpkgs.linuxPackages_5_0.anbox (anbox-modules-2018-09-08-5.0.21)
  Anbox ashmem and binder drivers.

* nixpkgs.linuxPackages_5_0.ati_drivers_x11 (ati-drivers-15.12-5.0.21)
  ATI Catalyst display drivers

* nixpkgs.linuxPackages_5_0.batman_adv (batman-adv-2019.2-5.0.21)
  B.A.T.M.A.N. routing protocol in a linux kernel module for layer 2

* nixpkgs.linuxPackages_5_0.bbswitch (bbswitch-0.8-5.0.21)
  A module for powering off hybrid GPUs

* nixpkgs.linuxPackages_5_0.bcc (bcc-0.10.0)
  Dynamic Tracing Tools for Linux

* nixpkgs.linuxPackages_5_0.beegfs-module (beegfs-module-7.0-5.0.21)
  High performance distributed filesystem with RDMA support

* nixpkgs.linuxPackages_5_0.bpftrace (bpftrace-0.9)
  High-level tracing language for Linux eBPF

* nixpkgs.linuxPackages_5_0.broadcom_sta (broadcom-sta-6.30.223.271-5.0.21)
  Kernel module driver for some Broadcom's wireless cards

* nixpkgs.linuxPackages_5_0.can-isotp (can-isotp-20180629)
  Kernel module for ISO-TP (ISO 15765-2)

* nixpkgs.linuxPackages_5_0.chipsec (chipsec-1.3.7)
  Platform Security Assessment Framework

* nixpkgs.linuxPackages_5_0.cpupower (cpupower-5.0.21)
  Tool to examine and tune power saving features

* nixpkgs.linuxPackages_5_0.cryptodev (cryptodev-linux-1.9-5.0.21)
  Device that allows access to Linux kernel cryptographic drivers

* nixpkgs.linuxPackages_5_0.deepin-anything (deepin-anything-module-0.1.0-5.0.21)
  Deepin file search tool (kernel modules)

* nixpkgs.linuxPackages_5_0.dpdk (dpdk-17.11.2-5.0.21)
  Set of libraries and drivers for fast packet processing

* nixpkgs.linuxPackages_5_0.ena (ena-2.0.2-5.0.21)
  Amazon Elastic Network Adapter (ENA) driver for Linux
lines 1-50
```
if I add `boot.kernelPackages=pkgs.linuxPackages_5_0;` to `/etc/nixos/configuration.nix` I get
```
sudo nixos-rebuild switch --upgrade                                                                                                                           02:14 Dur  ✔ 
unpacking channels...
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: The option `documentation.nixos.includeAllModules' defined in `/etc/nixos/configuration.nix' does not exist.
(use '--show-trace' to show detailed location information)
building Nix...
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
building the system configuration...
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: The option `documentation.nixos.includeAllModules' defined in `/etc/nixos/configuration.nix' does not exist.
(use '--show-trace' to show detailed location information)
```



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.55, NixOS, 19.09pre183832.20b993ef2c9 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixpkgs-19.09pre183832.20b993ef2c9"`
 - channels(paki): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63951
