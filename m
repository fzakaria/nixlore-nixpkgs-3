From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-ndi not working
Date: Fri, 13 Mar 2020 18:19:25 +0000
Message-ID: <82506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82506
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The obs-ndi plugin seems to be broken.

### Steps to reproduce
Install obs-studio and obs-ndi from unstable.
"Install" the plugin as described in https://github.com/NixOS/nixpkgs/blob/c95664665d15ccbf4a490c3db7c07b00925788a1/pkgs/applications/video/obs-studio/obs-ndi.nix
```
nix-env -f "<nixpkgs>" -iA obs-ndi
mkdir -p ~/.config/obs-studio/plugins/bin
ln -s ~/.nix-profile/lib/obs-plugins/obs-ndi.so ~/.config/obs-studio/plugins/bin/
```
When starting OBS the NDI settings don't show up under "Tools" and also not under Filters.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.103, NixOS, 19.09.git.177bc66 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2229.d7843c8add6, unstable-20.09pre215947.82b54d49066"`
 - channels(sohalt): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82506
