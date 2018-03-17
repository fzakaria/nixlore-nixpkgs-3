From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/libvirtd: add option to run qemu as non-root
Date: Sat, 17 Mar 2018 23:50:21 +0000
Message-ID: <37281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37281
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In current NixOS, `libvirtd` runs `qemu` processes as root by default. This increases security risk and is not necessary for most applications.

Users can of course manually modify the user for qemu processes using the `virtualisation.libvirtd.qemuVerbatimConfig` option, but that is rather inconvenient.

This change adds a new NixOS option `virtualisation.libvirtd.qemuRunAsRoot`.
If false ~~(the default)~~, `qemu` is run as a non-privileged user `qemu-libvirtd`.

Other distros with a similar default behaviour include Debian, Arch and Fedora.


Edit: As per discussion below, this now implements a first step by adding the `qemuRunAsRoot` option but setting it to `false` by default to avoid permission issues with existing guests.
The plan is to change the default to `true` later in a separate PR to ease the transition.

###### Things done

Manually tested.

---

/cc @fpletz @volth

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37281
base-commit: a9c48a0ad332f2738801f77ae2d9326b9520f227
