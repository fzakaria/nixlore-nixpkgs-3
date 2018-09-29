From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cpupower commands in powerUpCommands do not find modprobe
Date: Sat, 29 Sep 2018 12:32:53 +0000
Message-ID: <47523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47523
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The following fails for me with

> stage-2-init: sh: modprobe: command not found
> stage-2-init: Error setting perf-bias value on CPU 0

 in powerManagement.powerUpCommands:

 `${pkgs.cpupower}/bin/cpupower -c all set -b 15`

The reason seems to be, that kmod is not pulled into stage-2 init.

Superficially related but really seems to be a separate issue: https://github.com/NixOS/nixpkgs/issues/9611



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.10, NixOS, 19.03pre153673.a70d3bab72d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(root): `"nixos-19.03pre153673.a70d3bab72d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47523
