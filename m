From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packageOverrides no longer respected by aliases
Date: Mon, 05 Sep 2016 11:52:15 +0000
Message-ID: <18316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18316
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, in `all-packages.nix` we have:

```
dbus_tools = self.dbus.out;
dbus_daemon = self.dbus.daemon;
```

while in `nixos/modules/config/no-x-libs.nix` we have:

```
nixpkgs.config.packageOverrides = pkgs:
  { dbus = pkgs.dbus.override { x11Support = false; }; };
```

In NixOS 16.09, the override to `dbus` is no longer propagated to `dbus_tools` and `dbus_daemon`. Thus these continue to use `libX11`. This is a regression from 16.03. (Workaround in ba70ce28ae4032a4674634c2a00615f7a0908357.)

Changing `self` back to `pkgs` restores the 16.03 behaviour, where overrides did propagate properly.

So should we change `self` back to `pkgs` everywhere, or should `self` be fixed?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18316
