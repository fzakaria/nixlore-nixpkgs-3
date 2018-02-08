From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QEMU guest agent not available in OpenStack Nova image
Date: Thu, 08 Feb 2018 01:29:43 +0000
Message-ID: <34722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34722
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built an OpenStack VM image using https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/openstack/nova-image.nix (specifically `nix-build '<nixpkgs/nixos>' -A config.system.build.novaImage --arg configuration "{ imports = [ <nixpkgs/nixos/maintainers/scripts/openstack/nova-image.nix> ]; }"`) and the resulting image does not have `qemu-ga` available.

The administrators of the OpenStack deployment I'm using tell me this is essential, so I am looking at how to make it available. It seems like the `qemu-ga` binary is made available by installing `qemu` itself, though e.g. [Gentoo's qemu-guest-agent ebuild](https://gitweb.gentoo.org/repo/gentoo.git/tree/app-emulation/qemu-guest-agent/qemu-guest-agent-2.10.1.ebuild#n48) seems to build *only* the guest agent.

If the guest agent is indeed required for things like snapshotting Nova VMs, it seems like `nova-image.nix` should ensure qemu is installed and a systemd unit created to start `qemu-ga`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 17.09.2816.ae24fad5abf (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2816.ae24fad5abf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34722
