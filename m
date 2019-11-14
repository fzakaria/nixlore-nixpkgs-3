From: "h0m1" <h0m1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?stage-1.nix_/_mktemp:_failed_to_create_directory_via_template_?= =?utf-8?q?=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_sys?= =?utf-8?q?tem?=
Date: Thu, 14 Nov 2019 15:49:26 +0000
Message-ID: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404
X-GitHub-Login: h0m1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When "nixos-rebuild boot" is executed from /nix/store (cwd is readonly) it fails with an error message. 

It works when you call it from a writeable directory.

In my case the problem only occurs, when the option "boot.initrd.network.ssh" is enabled. Without it works.

What also happend is a broken bootloader. The system did not boot anymore after this failure. A reinstallation of the bootloader was needed.

**To Reproduce**

1. activate the following options:

boot.initrd.network.enable = true;
boot.initrd.network.ssh.enable = true;
boot.initrd.network.ssh.port = 5022;
boot.initrd.network.ssh.hostECDSAKey = /etc/nixos/secrets/ecdsa-hostkey;

2. open a shell and change the working directory to /nix/store

3. execute "nixos-rebuild boot"

**Expected behavior**
nixos-rebuild should work from every working directory.

**Additional context**
I think it is related to function "initialRamdiskSecretAppender" in "nixos/modules/system/boot/stage-1.nix"

The mktemp-call creates a directory in the working directory.

It only happens when config.boot.initrd.secrets is not empty.

**Metadata**

nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 20.03pre200231.7827d3f4497 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(micha): `""`
 - channels(root): `"nixos-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

[console.txt](https://github.com/NixOS/nixpkgs/files/3847200/console.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73404
