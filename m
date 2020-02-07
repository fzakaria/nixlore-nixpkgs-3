From: "eoli3n" <eoli3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "failed to remove /lib /lib64" when rebuild
Date: Fri, 07 Feb 2020 10:18:11 +0000
Message-ID: <79439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79439
X-GitHub-Login: eoli3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i rebuild my configuration, i get two warnings
```
rmdir: failed to remove '/lib': No such file or directory
rmdir: failed to remove '/lib64': No such file or directory
```

**To Reproduce**
https://github.com/eoli3n/nix-config/blob/master/hosts/work/configuration.nix
```
nixos-rebuild switch
```

**Expected behavior**
No warnings

**Logs**
```
[...]
building '/nix/store/896l193vlmnfw44pw3ci8a0yi2x9y6mz-user-units.drv'...
building '/nix/store/amykxli2n9nbbaxdrhp0s5g8cq1waab1-etc.drv'...
building '/nix/store/6zi5xbma3h5yyq2ch4kyph2xzspi6icp-nixos-system-work-20.03pre211190.a21c2fa3ea2.drv'...
NOT restarting the following changed units: systemd-fsck@dev-disk-by\x2duuid-D9FD\x2dE1F4.service
activating the configuration...
setting up /etc...
reloading user units for user...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: polkit.service
```

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.100, NixOS, 20.03pre211190.a21c2fa3ea2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre211190.a21c2fa3ea2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:

I don't know which package does this

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79439
