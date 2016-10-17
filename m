From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: localectl fails to find x11 keyboard definitions
Date: Mon, 17 Oct 2016 17:37:44 +0000
Message-ID: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`localectl` (apparently part of `systemd`) looks in `/usr/share/X11/xkb` for keyboard definitions, not `/etc/X11/xkb' or '/nix/store/.../`.
### Steps to reproduce

```
$ localectl list-x11-keymap-options
Failed to open keyboard mapping list. No such file or directory

$ strace localectl list-x11-keymap-options |& grep xkb
open("/usr/share/X11/xkb/rules/base.lst", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
## Technical details
- System: 16.09.733.246c937 (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 16.09.733.246c937"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19629
