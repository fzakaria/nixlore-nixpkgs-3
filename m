From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/activation: add fisrt-start activation script support
Date: Mon, 13 Jan 2020 09:31:44 +0000
Message-ID: <77607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77607
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem: I had a RPi 3, and had no keyboard, no ethernet plug and no monitor. The only two ways to talk to it were via sdcard and WiFi.

Ideally it should be possible to:
- write nixos image to sdcard
- add /etc/nixos/configuration.nix to sdcard root's filesystem
- add startup script somewhere (which should setup WiFi, start sshd and run nixos-rebuild boot)
- let nixos run this script on first boot

It's impossible to build a custom image for RPi without having aarch64 machine, so there should be a standard way to customize sdcard system. I think something similar is already done for Amazon images.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77607
