From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd `graphical-session.target` does nothing
Date: Sat, 11 Feb 2017 15:57:53 +0000
Message-ID: <22671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22671
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new `graphical-session` target is supposed to provide a common place for services that require a graphical session to be running.

However, currently (using XFCE at least) this target has no interesting dependencies, so in practice depending on it has no effect.

```
> systemctl --user list-dependencies graphical-session.target
graphical-session.target
● └─basic.target
●   ├─paths.target
●   ├─sockets.target
●   └─timers.target
```

Looking at the examples in the manual, I *think* what's supposed to happen is that you create e.g. `gnome-session.target` which has `BindsTo=graphical-session.target`, so that if you are using GNOME then that will bring up `graphical-session.target`. It's possible that we'll get this for free with some upstream units, but we currently don't for XFCE (I haven't tried any other WMs).

I came across this while trying to fix https://github.com/NixOS/nixpkgs/issues/22670.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22671
