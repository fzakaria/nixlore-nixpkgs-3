From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkg-config not founding dbus-1
Date: Wed, 27 Dec 2017 01:40:22 +0000
Message-ID: <33096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33096
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to build `i3status-rs` from cargo with `cargo build --release`.
Pkg-config is complaining about not founding dbus-1.
`pkg-config --libs --cflags dbus-1` ~> No package 'dbus-1' found
`find /nix -name dbus-1.pc` ~> /nix/store/<hash>-dbus-1.10.24-dev/lib/pkgconfig/dbus-1.pc

`cargo build --release 2>`[err_log.txt](https://github.com/NixOS/nixpkgs/files/1588134/err_log.txt)

I tried to add `dbus` or `dbus_libs`, vainly.

### Steps to reproduce
[Here](//github.com/concatime/dotfiles/blob/master/README.md) is my step to install NixOS, and my [configuration](//github.com/concatime/dotfiles/blob/master/configuration.nix) files.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.9, NixOS, 18.03pre123638.1258d9a4914 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre123638.1258d9a4914"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33096
