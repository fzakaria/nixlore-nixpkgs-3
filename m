From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The dbus pkg-config file points to a missing directory
Date: Sun, 01 Feb 2015 09:45:36 +0000
Message-ID: <6086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6086
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test this by

```
> nix-shell ~/nixpkgs -p dbus -p pkgconfig --command 'pkg-config --cflags dbus-1'
-I/nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/include/dbus-1.0 -I/nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/lib/dbus-1.0/include

> ls /nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/include/dbus-1.0 /nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/lib/dbus-1.0/include
ls: cannot access /nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/lib/dbus-1.0/include: No such file or directory
ls: cannot access /nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/include/dbus-1.0: No such file or directory
```

Packages that use `pkg-config` to refer to the dbus header files are most likely broken.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6086
