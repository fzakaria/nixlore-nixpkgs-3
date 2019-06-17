From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Show IP in login prompt (?)
Date: Mon, 17 Jun 2019 12:29:01 +0000
Message-ID: <63322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63322
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a NixOS installation without graphical user interface and use DHCP to get an IP.

I have power, ethernet and a display connected to the device.

To connect via ssh, i have to connect a keyboard and type the password to login and get the IP.

It would be helpful to see the primary IP in login prompt!

It's probably not that easy to get the primary IP. On traditional systems the NIC is called eth0, but with systemd, it's called differently on every system. In my case, i use a bridge called br0.

For my nixos-containers, i use `ip -4 addr show eth0 | grep -oP '(?<=inet\s)\d+(\.\d+){3}'` to get the IP.

The login help text seem to be defined here: https://github.com/NixOS/nixpkgs/blob/release-19.03/nixos/modules/services/ttys/agetty.nix

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.46, NixOS, 19.03.172758.36516712916 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172883.1601f559e89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63322
