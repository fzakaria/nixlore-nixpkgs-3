From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: light-locker is broken
Date: Fri, 14 Oct 2016 00:15:02 +0000
Message-ID: <19535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19535
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
pkgs/development > light-locker

** (process:25121): WARNING **: Schema "apps.light-locker" not found. Not storing runtime settings.

** (light-locker:25121): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
process 25121: arguments to dbus_message_new_method_call() were incorrect, assertion "path != NULL" failed in file dbus-message.c line 1363.
This is normally a bug in some application using the D-Bus library.
  D-Bus not built with -rdynamic so unable to print a backtrace
zsh: abort      light-locker
```
### Steps to reproduce
1. `nix-env -i light-locker`
2. `light-locker`
## Technical details

17.03.git.2b300c9 (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19535
