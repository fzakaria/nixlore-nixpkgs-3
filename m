From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: USB redirect broken in virt-viewer
Date: Thu, 08 Mar 2018 15:57:24 +0000
Message-ID: <36533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36533
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
USB redirect is brokoen in virt-viewer.
![selection_016](https://user-images.githubusercontent.com/723199/37160921-9a0d4ff6-22f1-11e8-9073-a39bd6a6090c.png)

Listing of directory shows the issue:
`/nix/store/rlkv757g7fmz05qfh1xpdg44zg2v2qfv-spice-gtk-0.34/bin/spice-client-glib-usb-acl-helper -> /run/wrappers/bin/spice-client-glib-usb-acl-helper
/nix/store/rlkv757g7fmz05qfh1xpdg44zg2v2qfv-spice-gtk-0.34/bin/spice-client-glib-usb-acl-helper.real
`
The symlink shows to itself instead of spice-client-glib-usb-acl-helper.real

### Steps to reproduce
- Open virt-viewer
- Connect to qemu/kvm/libvirt
- Try to redirect USB
- Read the error message

## Technical details
### NixOS details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
 - nix-channel: `https://nixos.org/channels/nixos-unstable`

### Device details
 - device: `20J6S0DM00 ThinkPad T470p`
 - cpu: `Intel(R) Core(TM) i7-7700HQ CPU @ 2.80GHz`
 - gpu: `Intel Corporation Device 591b (rev 04)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36533
