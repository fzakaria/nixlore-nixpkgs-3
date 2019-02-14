From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing vagrant on darwin from HEAD fails with `missing kernelArch`
Date: Thu, 14 Feb 2019 07:12:51 +0000
Message-ID: <55751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55751
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

> nix-env -f ~/nixpkgs/ -i vagrant --show-trace
installing 'vagrant-2.2.0'
error: while evaluating the attribute 'postInstall' of the derivation 'vagrant-2.2.0' at /Users/crestani/nixpkgs/pkgs/development/ruby-modules/gem/default.nix:94:3:
while evaluating 'makeSearchPath' at /Users/crestani/nixpkgs/lib/strings.nix:122:5, called from /Users/crestani/nixpkgs/pkgs/development/tools/vagrant/default.nix:56:23:
while evaluating anonymous function at /Users/crestani/nixpkgs/lib/strings.nix:123:77, called from undefined position:
while evaluating anonymous function at /Users/crestani/nixpkgs/pkgs/development/tools/vagrant/default.nix:57:15, called from undefined position:
while evaluating the attribute 'buildInputs' of the derivation 'libguestfs-1.38.6' at /Users/crestani/nixpkgs/pkgs/development/libraries/libguestfs/default.nix:13:3:
while evaluating the attribute 'buildInputs' of the derivation 'systemd-239.20190110' at /Users/crestani/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:22:3:
while evaluating the attribute 'ARCH' of the derivation 'linux-headers-4.18.3' at /Users/crestani/nixpkgs/pkgs/os-specific/linux/kernel-headers/default.nix:8:5:
while evaluating the attribute 'hostPlatform.platform.kernelArch' at /Users/crestani/nixpkgs/lib/systems/default.nix:26:7:
missing kernelArch

### Steps to reproduce

- Bleeding-edge checkout of `nix-pkgs` in `~/nix-pkgs`
- nix-env -f ~/nixpkgs/ -i vagrant --show-trace

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(crestani): `"nixpkgs-19.03pre153206.f753852e11d"`
 - nixpkgs: `/Users/crestani/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55751
