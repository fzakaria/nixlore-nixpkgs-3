From: "edmundnoble" <edmundnoble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System mostly broken after nix-channel --update
Date: Sun, 01 Jul 2018 00:30:24 +0000
Message-ID: <42831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42831
X-GitHub-Login: edmundnoble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Sorry if this belongs on a different repo; first Nix issue.

After a `nix-channel --update`, multiple links to applications are missing from `/run/current-system/sw/bin`. As well, every time I reboot and `nixos-rebuild switch`, it restarts and reloads multiple services on my system, and reports that "new units were started". Sometimes, my system reboots for some reason before it can finish. If I don't reboot and still repeatedly run it, `nixos-rebuild switch` does a lot of work every time (building a fresh system configuration, activating the configuration, setting up /etc, setting up tmpfiles), despite no changes to `configuration.nix` in between. 

I think it's completely hosed, but I have no idea how or why.

I'm going to create a new VM, but I'll keep this one around if I can do any debugging stuff.

### Steps to reproduce

My configuration.nix is available at https://github.com/edmundnoble/dotfiles/blob/master/configuration.nix, and I don't use any other files to manage my nix.

I'm not sure using the file will reproduce the issue: it seems to be a state problem. But collecting all garbage and removing all old generations fixed nothing.

## Technical details
```
  - system: `"x86_64-linux"`
  - host os: `Linux 4.14.34, NixOS, 18.03.132021.c0c5571ec1a (Impala)`
  - multi-user?: `yes`
  - sandbox: `no`
  - version: `nix-env (Nix) 2.0`
  - channels(root): `"nixos-18.03.132803.2f06e04b74e"`
  - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Update: Spinning up a new VM, the exact same thing happened with a modestly modified `configuration.nix`. At present, I am capable of reliably reproducing this completely system-breaking bug with just `sudo nix-channel --update`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42831
