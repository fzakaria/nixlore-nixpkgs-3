From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unwanted channels_root folder in .nix-defexpr
Date: Sat, 28 Apr 2018 13:40:43 +0000
Message-ID: <39651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39651
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I use a custom nixpkgs fork, built and located at `/run/current-system/nixpkgs` for my nixos setup. So I set
```
  nix.nixPath = [ "nixpkgs=/run/current-system/nixpkgs" ];
```
And make `~/.nix-defexpr/channels/nixpkgs/default.nix` file contains a single line:
```
import <nixpkgs>
```
But each time when I run `nixos-rebuild switch`, it creates `~/.nix-defexpr/channels_root` folder which completely breaks the above setup, and I need to manually remove that folder every time. Is there a way to completely disable `channels_root`?

### Steps to reproduce

Make sure `~/.nix-defexpr/channels_root` folder does not exist. Run `nixos-rebuild`, that folder appears again.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09.git.8cc5c7af449 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-17.03.899.c87abfae79"`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39651
