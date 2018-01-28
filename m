From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Terminal broken under NixOS-17.09.2826.5141f28405e
Date: Sun, 28 Jan 2018 19:58:04 +0000
Message-ID: <34364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34364
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On the graphical image as well as a system installed from it `terminfo` is broken. This manifests in the form of `clear` and `reset` not work and `nano` only displaying available commands at the bottom with no file content or way to edit anything. I would classify this as a blocker since I only have `nano` as an editor on the installation and `cat`/`echo` are no real alternatives.

The problem seems to be that `ncurses-6.0-20170902` installs a broken `terminfo` database to `/run/current-system/sw/share/terminfo/`. There any lowercase entry that has corresponding uppercase entries is followed by `~nix~case~hack~1`. Both the entry for `l`(with `linux` in it) and `x`(`xterm*`) have these.

Creating a copy of this directory where the postfixes are removed and setting the `TERMINFO_DIRS` environment variable to point to that directory fixes the problems. This isn't an acceptable fix though.

### Steps to reproduce

1. run the iso
2. login
3. enter `clear`
   **actual**: `'linux': unknown terminal type.`
   **excpected**: a cleared terminal.

## Technical details

```
 - system: `x86_64-linux`
 - host os: `Linux 4.9.77, NixOS, 17.09.2826.5141f28405e (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34364
