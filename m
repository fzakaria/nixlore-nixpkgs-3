From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'nixos-config' not found in Nix search path after update to 20.03
Date: Sat, 25 Apr 2020 17:07:06 +0000
Message-ID: <86012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86012
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After updating from 19.09 to 20.03, further `nixos-rebuild` invocations fail with an error about not finding nixos-config in the Nix search path.

**Edit:** This issue is still present for me even after doing a clean install of NixOS from the 20.03 installer, and occurs with the default configuration.nix produced by `nixos-generate-config`.

**To Reproduce**
Steps to reproduce the behavior:
1. Update to 20.03, or perform a fresh install.
2. Make a change to configuration.nix (for example, add a package to `environment.systemPackages`
3. Execute a `nixos-rebuild`.

**Expected behavior**
`nixos-rebuild switch` should begin building the new configuration.

**Screenshots**
>unpacking channels...
>created 3 symlinks in user environment
>error: file `nixos-config` was not found in the Nix search path (add it using $NIX_PATH or -I), at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/default.nix:1:60
>(use '--show-trace' to show detailed location information)
>building Nix... 
>error: file `nixos-config` was not found in the Nix search path (add it using $NIX_PATH or -I), at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/default.nix:1:60
>(use '--show-trace' to show detailed location information)
>building the system configuration...
>error: file `nixos-config` was not found in the Nix search path (add it using $NIX_PATH or -I), at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/default.nix:1:60
>(use '--show-trace' to show detailed location information)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.17, NixOS, 20.03.1445.95b9c99f6d0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03, home-manager-20.03, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86012
