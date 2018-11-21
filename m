From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KVM, libvirt, VirtManager ES1370 audio broken
Date: Wed, 21 Nov 2018 20:32:26 +0000
Message-ID: <50888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50888
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have installed Windows XP on KVM using Virtual Machine Manager.

I have selected ES1370 audio device as described here: https://www.linux-kvm.org/page/Sound

Virtual audio device is detected by Windows and audio can be played back, but i don't hear it.

![screenshot from 2018-11-21 20-57-37](https://user-images.githubusercontent.com/91113/48866723-1f5f7780-edd4-11e8-9a07-5f219a8999b7.png)

I use GNOME3 desktop with pulseaudio.

I would expect that it just works (in best case). Can it be fixed or do i have to configure anything manually in addition?

### Steps to reproduce

1. enable KVM

```
  virtualisation.libvirtd = {
    enable = true;
    qemuPackage = pkgs.qemu_kvm;
  };
```
2. put user in group libvirtd
3. install package virtmanager
4. connect to local hypervisor
5. install OS
6. play audio

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 18.09.1363.b37872d4268 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.09.1363.b37872d4268, nixos-hardware, nixos-unstable-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50888
