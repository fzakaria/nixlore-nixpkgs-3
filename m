From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt plugin error on VirtualBox
Date: Thu, 08 Aug 2019 06:40:52 +0000
Message-ID: <66314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66314
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

VirtualBox fails to starts due to the following error

```
VirtualBox 
Qt WARNING: Could not find the Qt platform plugin "xcb" in ""
Qt FATAL: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    28579 abort      VirtualBox
```

**To Reproduce**

On the current unstable channel (updated today) this error pops up in all three ways
```
      virtualbox
      # or
      virtualboxWithExtpack
     # or
      (virtualbox.override {
        enableHardening = true;
        extensionPack = pkgs.virtualboxExtpack;
      })
```

on top of the virutal box packages, I also have in my configuration the following
```
  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableHardening = false;
  virtualisation.docker.enable = true;
  virtualisation.docker.liveRestore = false;
```

pure shell also fails

```
[hlolli@hlolli:~]$ nix-shell -p virtualbox --pure

[nix-shell:~]$ VirtualBox 
Qt WARNING: Could not find the Qt platform plugin "xcb" in ""
Qt FATAL: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted

[nix-shell:~]$ 
```

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.64, NixOS, 19.09pre188002.e275a6c2f38 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"musnix, nixos-19.09pre188002.e275a6c2f38, nixos-unstable-19.09pre188002.e275a6c2f38"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66314
