From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-panel searches wrong directories for plugins
Date: Tue, 17 Apr 2018 12:50:27 +0000
Message-ID: <39068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39068
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I launch xfce4-panel, it searches for plugins in `/run/current-system/sw/share/xfce4/panel/plugins` and in `/run/current-system/sw/share/xfce4/panel-plugins`, but all plugins are installed into `/run/current-system/sw/lib/xfce4/panel/plugins` and there are not any .desktop files present at the first two paths above.


### Steps to reproduce
1. Install `xfce.xfce4-panel` (some plugins are already included)
2. Launch `strace -e open xfce4-panel 2>&1 | grep plugins` to see which directories are searched for plugins and observe their absence:
```
open("/run/current-system/sw/share/xfce4/panel/plugins", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
open("/run/current-system/sw/share/xfce4/panel-plugins", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39068
