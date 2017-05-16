From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME3 screen/desktop sharing not working
Date: Tue, 16 May 2017 18:09:11 +0000
Message-ID: <25833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25833
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Enabling Screen Sharing in GNOME Settings silently fails. Looking in the system journal shows the problem:

```
mai 16 19:55:42 mini gnome-settings-[19266]: Failed to StartUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit vino-server.service not found.
mai 16 19:55:45 mini gnome-settings-[19266]: Failed to StopUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit vino-server.service not loaded.
mai 16 19:55:46 mini gnome-settings-[19266]: Failed to StartUnit service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit vino-server.service not found.
```

The missing .service file exists in the Nix store, so it's just a matter of enabling it somehow:

```
$ find /nix/store/ -name vino-server.service
/nix/store/947d1l7c8g31g8ap8gwq6p310vj9i16r-vino-3.22.0/lib/systemd/user/vino-server.service
/nix/store/smqj6ajqp9s4csg4rg4fib6hn65vppra-system-path/lib/systemd/user/vino-server.service
/nix/store/z3wka119vp2lzcm6giaa3n4d5ip2hn04-system-path/lib/systemd/user/vino-server.service
/nix/store/fyc50cj8aah4yz2q1gji5lrwf1pjs2kz-vino-3.22.0/lib/systemd/user/vino-server.service
/nix/store/yi1f0qhsb21q00i0gh4xj4mh2f50fi3j-system-path/lib/systemd/user/vino-server.service
```
## Steps to reproduce:

Enable screen sharing in ```gnome-control-center sharing```. Try to connect from another PC and/or check listening sockets.

## Technical details

System: NixOS 17.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25833
