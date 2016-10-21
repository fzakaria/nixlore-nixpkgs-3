From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DBus is broken on Xfce
Date: Fri, 21 Oct 2016 11:13:18 +0000
Message-ID: <19750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19750
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting Xfce after an update, I get this:

```
$ echo $DBUS_SESSION_BUS_ADDRESS 
unix:abstract=/tmp/dbus-yvEWqzlS5z,guid=ce9642d21b094b432feae6cf5809f6bb;unix:abstract=/tmp/dbus-SZQEK1FwoS,guid=2276c0f34b70c1db887a93125809f6bb
$ ls /tmp/dbus-yvEWqzlS5z
ls: cannot access '/tmp/dbus-yvEWqzlS5z': No such file or directory
```

All applications that require DBus fail to start (e.g. taffybar).
### Steps to reproduce
1. Start Xfce session;
2. Run anything dbus-dependent;
3. Observe an error.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 09e4b78b48fa9b5da00f44d2c01f0f9f16c3d406 (with unrelated patches on top)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19750
