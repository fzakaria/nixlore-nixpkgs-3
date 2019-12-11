From: "SerhiyMakarenko" <SerhiyMakarenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python send2trash from unstable should be 1.5.0 but it 1.4.2 in fact
Date: Wed, 11 Dec 2019 15:43:03 +0000
Message-ID: <75514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75514
X-GitHub-Login: SerhiyMakarenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm installing send2trash Python lib from the unstable channel. It should be the 1.5.0 version, but it 1.4.2 in fact.

**To Reproduce**
Steps to reproduce the behavior:
1. In `configuration.nix` write the following:
```
{ config, pkgs, ... }:
let
  unstableTarball =
    fetchTarball
      https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz;
in
{
...
  nixpkgs.config = {
    packageOverrides = pkgs: {
      unstable = import unstableTarball {
        config = config.nixpkgs.config;
      };
...
    };
  };
   systemPackages = with pkgs; [
...
      unstable.python37Packages.send2trash
...
    ];
  };

  system.stateVersion = "19.09";
}
```
2. Run `sudo nix-collect-garbage -d`
3. Run `sudo nixos-rebuild switch`
4. Check send2trash buld results:
```
[17:20] serhiy_makarenko [/home/serhiy_makarenko] > ls-lah /nix/store/ | grep Send2Trash
-r--r--r--  1 root root     1995 Jan  1  1970 1zb90lrn4jhsqv1r8362fwi8g9iapymg-python3.7-Send2Trash-1.5.0_fish-completions.drv
-r--r--r--  1 root root     3150 Jan  1  1970 j14syk4i36rmr1g7dqikzc2xym2hrj69-python3.7-Send2Trash-1.5.0.drv
dr-xr-xr-x  4 root root     4096 Jan  1  1970 k0cmz4mz73fzjw3njfqnqx6dc0wkiga1-python3.7-Send2Trash-1.5.0
[17:21] serhiy_makarenko [/home/serhiy_makarenko] > ls -lah /nix/store/k0cmz4mz73fzjw3njfqnqx6dc0wkiga1-python3.7-Send2Trash-1.5.0/lib/python3.7/site-packages/
total 8
dr-xr-xr-x 3 root root 4096 Jan  1  1970 send2trash
dr-xr-xr-x 2 root root 4096 Jan  1  1970 Send2Trash-1.4.2.dist-info
[17:36] serhiy_makarenko [/home/serhiy_makarenko] > cat /nix/store/k0cmz4mz73fzjw3njfqnqx6dc0wkiga1-python3.7-Send2Trash-1.5.0/lib/python3.7/site-packages/Send2Trash-1.4.2.dist-info/METADATA
Metadata-Version: 2.1
Name: Send2Trash
Version: 1.4.2
Summary: Send file to trash natively under Mac OS X, Windows and Linux.
```

**Expected behavior**
The expected result should be:
```
[17:21] serhiy_makarenko [/home/serhiy_makarenko] > ls -lah /nix/store/k0cmz4mz73fzjw3njfqnqx6dc0wkiga1-python3.7-Send2Trash-1.5.0/lib/python3.7/site-packages/
total 8
dr-xr-xr-x 3 root root 4096 Jan  1  1970 send2trash
dr-xr-xr-x 2 root root 4096 Jan  1  1970 Send2Trash-1.5.0.dist-info
[17:36] serhiy_makarenko [/home/serhiy_makarenko] > cat /nix/store/k0cmz4mz73fzjw3njfqnqx6dc0wkiga1-python3.7-Send2Trash-1.5.0/lib/python3.7/site-packages/Send2Trash-1.5.0.dist-info/METADATA
Metadata-Version: 2.1
Name: Send2Trash
Version: 1.5.0
Summary: Send file to trash natively under Mac OS X, Windows and Linux.
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

**Link to the nix package**
[pkgs/development/python-modules/send2trash/default.nix](https://github.com/NixOS/nixpkgs/blob/3140fa89c51233397f496f49014f6b23216667c2/pkgs/development/python-modules/send2trash/default.nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75514
