From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus-update-activation-environment is broken
Date: Tue, 23 Aug 2016 16:58:43 +0000
Message-ID: <17943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17943
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ dbus-update-activation-environment --systemd --all
dbus-update-activation-environment: warning: error sending to systemd:
org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1
exited with status 1
```

I believe this is due to `systemd --user` not running on the session bus. This is in turn caused (I think) by the fact that NixOS is not using socket activation for D-Bus.
### Steps to reproduce
1. Log in to a KDE 5 session.
2. Enter the command above in any terminal.
## Technical details
- System: 16.09.git.fb0f394 (Flounder)
- Nix version: nix-env (Nix) 1.12pre4523_3b81b26
- Nixpkgs version: 1df4dd6bf568a5eb75f07a60bda4e5ca406cc7b4

/cc systemd maintainer @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17943
