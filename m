From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No archive context menu after installing thunar-archive-plugin
Date: Fri, 16 Aug 2019 22:12:47 +0000
Message-ID: <66735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66735
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing thunar-archive-plugin, either via `environment.systemPackages` or `services.xserver.desktopManager.xfce.thunarPlugins`, does not change the context menu when right-clicking .tar.gz files.

**To Reproduce**
Steps to reproduce the behavior:
1. Install thunar-archive-plugin as mentioned above
2. Restart Thunar
3. Right-click an archive file

**Expected behavior**

An option to decompress the archive should show up in the context menu.

**Screenshots**

![2019-08-17-100307_3200x1800_scrot](https://user-images.githubusercontent.com/168301/63200969-69f9f000-c0d7-11e9-858e-3442f9e7884a.png)

**Metadata**

```
$ nix run nixpkgs.nix-info --command nix-info --markdown | sed "s/$USER/username/" # package metadata 
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.61, NixOS, 19.03.173198.aeeb30a3b29 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173198.aeeb30a3b29"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: xfce.thunar-archive-plugin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66735
