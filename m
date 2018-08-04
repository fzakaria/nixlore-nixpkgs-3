From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vim appears no longer to be built with GUI
Date: Sat, 04 Aug 2018 03:34:22 +0000
Message-ID: <44440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44440
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixpkgs's Vim packages appear no longer to be built with GUI support. Packages affected include `vim`, uncustomized `vim_configurable`, and customized `vim_configurable`, even if the last has its `gui` parameter explicitly set (`vim_configurable.override {gui = "gtk3";}`).

### Steps to reproduce

    nix-build '<nixpkgs>' -A vim
    ./result/bin/vim -g

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.09pre147850.2428f5dda13 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre147850.2428f5dda13"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44440
