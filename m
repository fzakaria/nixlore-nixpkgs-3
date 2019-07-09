From: "kindaro" <kindaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkg-config does not know any libraries.
Date: Tue, 09 Jul 2019 15:02:36 +0000
Message-ID: <64530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64530
X-GitHub-Login: kindaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I need to have some libraries, such as `libsystemd`, available and visible with `pkg-config` to do my programming. Unfortunately, I discover that `pkg-config --list-all` output is completely blank. I can fix it by an appropriate assignment of `PKG_CONFIG_PATH`, but I would expect it to work out
of the box.

### Steps to reproduce

Install Nix and then install `systemd` and `pkg-config` via `nix-env`.

    % pkg-config --modversion libsystemd
    Package libsystemd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libsystemd.pc'
    to the PKG_CONFIG_PATH environment variable
    No package 'libsystemd' found
    % export PKG_CONFIG_PATH=$(dirname `find /nix -name 'libsystemd.pc'`)
    % pkg-config --modversion libsystemd
    242

## Technical details

    % nix-shell -p nix-info --run "nix-info -m"
    warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' does not exist, ignoring
    warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' does not exist, ignoring
     - system: `"x86_64-linux"`
     - host os: `Linux 5.1.16-arch1-1-ARCH, Arch Linux, noversion`
     - multi-user?: `yes`
     - sandbox: `yes`
     - version: `nix-env (Nix) 2.2.2`
     - channels(kindaro): `"nixpkgs-19.09pre184803.d567c486ca5"`
    warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' does not exist, ignoring
     - nixpkgs: `/home/kindaro/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64530
