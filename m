From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] systemd: enable timedated, hostnamed, localed.
Date: Sun, 06 Dec 2015 18:46:03 +0000
Message-ID: <11510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11510
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP because this depends on a patch to our systemd fork: nixos/systemd#2

Right now, we disable the timedated, hostnamed, and localed services because they can modify the system configuration.  But this also disables the useful timedatectl, hostnamectl, and localectl utilities.

The systemd patch disables the problematic dbus methods in these services and makes them return error messages instead.  This PR then enables the services.

With this PR, timedatectl, hostnamectl, and localectl work fine if you use them read-only; as soon as you try to change the system configuration you get a useful error message:

```
# timedatectl set-ntp true
Failed to set ntp: Changing system settings via systemd is not supported on NixOS.
```

Fixes nixos/nixos#82

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11510
base-commit: a72ff7f4e7f439941dc81f32e0c0794b658deb20
