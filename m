From: "Flameslice" <Flameslice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SteamVR fails to load into games
Date: Mon, 21 Oct 2019 16:04:03 +0000
Message-ID: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554
X-GitHub-Login: Flameslice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
SteamVR fails to load into games due to failing get superuser access. Manually setting the permissions it expects also leads to unexpected behaviour. 

**To Reproduce**
Steps to reproduce the behavior:
1. Install a fresh version of Steam and SteamVR, I'm using an HTC Vive
2. When trying to launch, it will open a zenity instance asking for superuser permissions
3. Choosing either option will yield an error saying setup is incomplete, check a log.
4. The log reads "Error: setcap of vrcompositor-launcher failed.", the setcap is trying to set cap_sys_nice

**Expected behavior**
I'd expect to install steamvr, give it the permissions it asks for, either manually or through the zenity dialogue, then be able to play supported games. 

**Screenshots**
![fresh install](https://user-images.githubusercontent.com/8893110/67220986-bd9af980-f3f8-11e9-9486-d6d19b2f48b6.png)
![perms set manually](https://user-images.githubusercontent.com/8893110/67220996-bffd5380-f3f8-11e9-876a-5adc439c817a.png)


**Additional context**
Using the troubleshooting steps from [here](https://github.com/ValveSoftware/SteamVR-for-Linux/issues/203#issuecomment-511864060) yielded no results.
Additionally, overriding the steam package to be build with libcap did not change anything. 
`hardware.steam-hardware.enable = true;` is set in my config.nix.
If you continue after it fails to get access, games will load, but accept no input and the HMD will be stuck at the loading screen instead. 
When the permissions it wants were manually set the HMD did not show any output, and games would not load.
Launching steam via terminal and reading the output shows the error is thrown in ~/.local/share/Steam/steamapps/common/SteamVR/bin/vrstartup.sh
Here's the steam console output [with the perms set](https://pastebin.com/kfsNym41)
[and without](https://pastebin.com/sspSY2dT)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 20.03pre196836.1c40ee6fc44 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"home-manager, nixos-20.03pre196836.1c40ee6fc44"`
 - channels(kristian): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:nixpkgs.steam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71554
