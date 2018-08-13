From: "pblkt" <pblkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modprobe fails trying to access /lib/modules
Date: Mon, 13 Aug 2018 09:59:12 +0000
Message-ID: <44976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44976
X-GitHub-Login: pblkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to get DisplayLink working on unstable NixOS and it fails when `modprobe` tries to access the non-existing `/lib/modules`. It was an previous issue, #5492 that was fixed in 2015, and the workaround of `sudo -E` doesn't help either. 

### Steps to reproduce

1. Add `services.xserver.videoDrivers = ["displayLink"];` to `configuration.nix`
2. `sudo -E nixos-rebuild switch`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 18.09pre147850.2428f5dda13 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(user): `"nixpkgs"`
 - channels(root): `"nixos-18.09pre140528.e96ec37c008"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44976
