From: "jamescostian" <jamescostian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Partition Manager not running with sudo
Date: Tue, 24 Dec 2019 15:43:14 +0000
Message-ID: <76415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76415
X-GitHub-Login: jamescostian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If you open KDE Partition Manager using its ```.desktop``` file, it tells you that you aren't running it as root, and you won't be able to make any changes with it (rendering the program useless). The only workaround is running ```sudo partitionmanager``` (which is probably unintuitive to people with less linux experience) or changing the ```.desktop``` file (a bad idea when you want Nix to manage your system)

**To Reproduce**
Steps to reproduce the behavior:
1. Install ```partition-manager``` by adding it to your ```environment.systemPackages```
2. Run the ```.desktop``` file (e.g. in KDE, click on the start menu in the bottom left, type in partition manager, and click on the program)

**Expected behavior**
Use ```pkexec``` when clicking the ```.destop``` file for a seamless experience

**Screenshots**
![image](https://user-images.githubusercontent.com/1456118/71418739-b4fdb400-2631-11ea-94a4-9a10f7400cbe.png)

**Additional context**
The message mentions ```kdesu``` so I tried adding it to ```environment.systemPackages``` by hand, but that did not work.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.90, NixOS, 19.09.1682.bfdae0860e4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1682.bfdae0860e4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76415
