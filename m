From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio: Scripting support missing
Date: Thu, 10 Jan 2019 22:03:25 +0000
Message-ID: <53779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53779
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Starting with version 21.0, OBS added an optional feature to execute Python and Lua scripts. This functionality is currently missing. (I'm using 18.09, but unstable looks like it lacks it as well)

For the feature to be added, [the build instructions](https://github.com/obsproject/obs-studio/wiki/Install-Instructions#debian-based-build-directions) mention the following: (Debian is assumed)

> * Enabling obs-scripting support is determined at build time, and the following packages are required prior to executing cmake. If you've already ran cmake, without these packages, just install and re-run cmake
> 
>   `sudo apt-get install libluajit-5.1-dev swig python3-dev`

Adding `luajit`, `swig` and `python3` as `buildInputs` seems to work.


### Steps to reproduce

1. `nix-env -iA nixos.obs-studio`
2. `obs`
3. Click [Tools]. If the feature were enabled during build time, you'd see a [Scripts] menu entry.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.7, NixOS, 18.09.1574.135a7f9604c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1574.135a7f9604c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53779
