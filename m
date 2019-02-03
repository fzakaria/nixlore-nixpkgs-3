From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dual config booting causes sudo to always prompt for password
Date: Sun, 03 Feb 2019 14:23:48 +0000
Message-ID: <55126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55126
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have two configs that can be selected in GRUB and allow selecting which GPU to use - [from Nvidia wiki](https://nixos.wiki/wiki/Nvidia).
The first configures everything and specifies intel as primary gpu, the second imports the first and sets nvidia as primary gpu.

In the first config I have:
```

    security = {
        sudo.configFile = ''
          %gpu       ALL=(gpu) NOPASSWD: /run/current-system/sw/bin/zsh
        '';
...
    users = {
    ...
        extraGroups.gpu.gid = 2001;
        extraUsers.u = {
          ...
          extraGroups = [ ... "gpu" ];
        };
```
When booting the first config, if I run `sudo -u gpu -i`, everything works as expected and I'm logged is as this user without being prompted for a password.
However when I load the NVIDIA-only config, `sudo -u gpu -i` always requires a password.
Running `newgrp gpu` before the sudo command changes nothing.

The contents of `/etc/sudoers` and the groups the user belongs to are identical.

The NVIDIA-only config is [here](https://gist.github.com/unode/a86ad712fbc698d71c847b89d8733c89)

I also tried to `strace` the `sudo` call but the command receives a SIGABRT before anything relevant is shown.

### Steps to reproduce

To rebuild both configs I usually run (in this order):
```
nixos-rebuild switch -p nvidia_only -I nixos-config=/etc/nixos/nvidia_only.nix
nixos-rebuild switch
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.19, NixOS, 18.09.git.8a64746 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(u): `"nixos-unstable-18.03pre117690.ab2cc75f78"`
 - nixpkgs: `/var/nixpkgs-channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55126
