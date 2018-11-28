From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirtd: impossible to add hooks
Date: Wed, 28 Nov 2018 00:14:49 +0000
Message-ID: <51152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51152
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Placing files in `/etc/libvirt/hooks` as is normal has no effect. It seems that the libvirt package is built with `$(out)/var/lib` as sysconfdir, and [hooks are run from the sysconfdir folder](https://github.com/libvirt/libvirt/search?q=%2Fhooks%2F&unscoped_q=%2Fhooks%2F).

### Steps to reproduce

Place a script designed to run [on vm start](https://www.libvirt.org/hooks.html) in `/etc/libvirt/hooks`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.2, NixOS, 19.03.git.4f1a831 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51152
