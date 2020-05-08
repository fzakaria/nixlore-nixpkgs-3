From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot boot linux_latest_hardened on lvm-on-luks anymore
Date: Fri, 08 May 2020 11:56:53 +0000
Message-ID: <87260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87260
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since switching from `19.09` to `20.03` I needed to switch from `pkgs.linuxPackages_latest_hardened` to `pkgs.linuxPackages_latest`, otherwise the system does not boot anymore.

**To Reproduce**
Steps to reproduce the behavior:
1. Install system on lvm-inside-luks using either `20.03` or `unstable` channel
2. use `pkgs.linuxPackages_latest_hardened`
3. `sudo nixos-rebuild switch --upgrade`
4. `reboot`
5. enter password - gets accepted correctly - LUKS seems to be working
6. system does not boot - complains about missing root device

**Expected behavior**
Would boot :)

**Screenshots**
`latest_hardened`:
![IMG_20200508_124145](https://user-images.githubusercontent.com/217899/81402597-a0761000-9129-11ea-9300-6c90dde6dc1d.jpg)
`latest`:
![IMG_20200508_124257](https://user-images.githubusercontent.com/217899/81402635-b2f04980-9129-11ea-89a5-6aecc85aa0e8.jpg)

**Additional context**
All my config for this machine starts from [here](https://github.com/cyplo/dotfiles/blob/master/nixos/boxes/foureighty.nix) - I link this file in place of `/etc/nixos/configuration.nix`

**Notify maintainers**
@thoughtpolice maybe ?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.7, NixOS, 20.09pre223023.fce7562cf46 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(cyryl): `"home-manager, unstable-20.09pre223023.fce7562cf46"`
 - channels(root): `"nixos-20.09pre223023.fce7562cf46"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
^ using `unstable` channel with `latest` kernel right now

Happy to help debug this if needed :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87260
