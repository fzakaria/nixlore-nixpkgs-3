From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: User `pulse` is missing
Date: Fri, 19 Dec 2014 20:28:28 +0000
Message-ID: <5403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5403
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulse audio [adds the `pulse` user](https://github.com/NixOS/nixpkgs/blob/d15cd4875f7d20f6e1db6fa83852da5af466d208/nixos/modules/config/pulseaudio.nix#L148) only when it is installed system-wide. But it ships a dbus config for its system service which gets included as `/nix/store/…-system-path/etc/dbus-1/system.d/pulseaudio-system.conf` unconditionally.

As a result:

```
dbus-daemon[1697]: Unknown username "pulse" in message bus configuration file
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5403
