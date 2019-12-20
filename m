From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt (e.g. qtpass) icon lookup creates extreme syscall spam
Date: Fri, 20 Dec 2019 18:47:52 +0000
Message-ID: <76110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76110
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I start `qtpass` with `strace`, I notice an extreme amount of `access()` syscalls scroll by, like:

```
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32/stock/net/qtpass-tray.png", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32/stock/net/qtpass-tray.svg", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32/stock/object/qtpass-tray.png", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32/stock/object/qtpass-tray.svg", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32/stock/table/qtpass-tray.png", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32/stock/table/qtpass-tray.svg", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32/stock/text/qtpass-tray.png", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32/stock/text/qtpass-tray.svg", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32@2/actions/qtpass-tray.png", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32@2/actions/qtpass-tray.svg", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32@2/animations/qtpass-tray.png", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32@2/animations/qtpass-tray.svg", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32@2/apps/qtpass-tray.png", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32@2/apps/qtpass-tray.svg", F_OK) = -1 ENOENT (No such file or directory)
[pid 31267] access("/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share/icons/hicolor/32x32@2/categories/qtpass-tray.png", F_OK) = -1 ENOENT (No such file or directory)
```

Using `strace -f -wc qtpass` shows that there are more than 0.5 million (!) `access()` syscalls being made, of which 99.988% fail with `ENOENT`; only 76 icons are loaded:

```
% time     seconds  usecs/call     calls    errors syscall
------ ----------- ----------- --------- --------- ----------------
  6.78    4.339581           6    636315    636239 access
```

Consequently, `qtpass` takes a long time to start up.

`strace` itself adds significant overhead to "relatively fast" syscalls like `access()` (at least on SSDs, I'm using one; with a spinning disk it would likely be even worse), but nevertheless I have to wait ~2 seconds for `qtpass` to start even without strace. I suspect that icon lookup is a large part of that.

In general, even fast syscalls become slow when you do millions of them.

What determines the icon search directories on NixOS?

What can we do to reduce this extreme lookup directory spam?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76110
