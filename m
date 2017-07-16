From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE wallet broken
Date: Sun, 16 Jul 2017 01:22:20 +0000
Message-ID: <27416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27416
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
My KDE wallet has gone missing.  Here's what shows up in syslog:

```
xsession[2964]: Pass a valid window to KWallet::Wallet::openWallet().
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Invalid DBus reply:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: plasma-nm: Error opening kwallet.
xsession[2964]: Pass a valid window to KWallet::Wallet::openWallet().
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: The kwalletd service is still not registered
xsession[2964]: Invalid DBus reply:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
xsession[2964]: plasma-nm: Error opening kwallet.
```

Probably related to the kde/plasma 5.8 to 5.9 upgrade? I'm really not sure.


## Technical details

* System: 17.09pre110213.01c3847b9c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: "17.09pre110213.01c3847b9c"
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27416
