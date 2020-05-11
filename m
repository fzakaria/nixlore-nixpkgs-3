From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrongly configured org.freedesktop.systemd1 service on user's dbus session with i3
Date: Mon, 11 May 2020 11:40:35 +0000
Message-ID: <87502.c626650329@nixpkgs.nixlore.dev>
In-Reply-To: <87502@nixpkgs.nixlore.dev>
References: <87502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87502#issuecomment-626650329
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is some info about the user's dbus.socket unit:

```
$ systemctl cat --user dbus.socket
# /nix/store/h3nn2hinxz83zf6yi2fgq9k4dindlvbn-dbus-1.12.16/etc/systemd/user/dbus.socket
[Unit]
Description=D-Bus User Message Bus Socket

[Socket]
ListenStream=%t/bus
ExecStartPost=-/nix/store/zbxfs37qjj6ddrfnzrdnxnkrvvm1ddsf-systemd-245.3/bin/systemctl --user set-environment DBUS_SESSION_BUS_ADDRESS=unix:path=%t/bus

# /nix/store/732vj9z11pby21qc5hnrrwhdcvnixkg7-user-units/dbus.socket.d/overrides.conf
[Unit]

[Socket]
```
