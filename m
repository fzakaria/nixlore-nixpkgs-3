From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE wayland: screen does not turn off when specified in Energy Savings
Date: Sun, 05 Nov 2017 14:50:45 +0000
Message-ID: <31278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31278
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In a wayland session (run using `dbus-run-session startplasmacompositor` on a TTY), the screen never turns off.

The only applicable thing I can find in syslog is:

```
powerdevil.backlighthelper[4586]: QDBusArgument: read from a write-only object
```

The screen does turn off as expected in an X session.

### Steps to reproduce

1. Set a screen timeout in Energy Savings
2. Enter wayland session and do nothing

## Technical details

* System: 18.03.git.87099e3 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03.git.87099e3bbd
* Sandboxing enabled: false

(I'm using a local nixpkgs with out-of-tree commits (which do not touch plasma packages), but I'm currently based off nixpkgs cfafd6f5a819472911eaf2650b50a62f0c143e3e.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31278
