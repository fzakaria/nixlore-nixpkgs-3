From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: Include dbus alias of resolved unit
Date: Tue, 19 May 2020 08:51:23 +0000
Message-ID: <87263.c630681947@nixpkgs.nixlore.dev>
In-Reply-To: <87263@nixpkgs.nixlore.dev>
References: <87263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87263#issuecomment-630681947
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue.  Unlike most other services in systemd; upstream doesn't include the `target.wants` symlink by default, and the  service needs to be enabled by the administrator by doing `systemctl enable`.

Given we don't have `systemctl enable` in NixOS, we should make the alias through the module system.

Other units with this 'problem' are:
```
$ ag dbus-org
systemd-timesyncd.service.in
54:Alias=dbus-org.freedesktop.timesync1.service

systemd-homed.service.in
40:Alias=dbus-org.freedesktop.home1.service

systemd-networkd.service.in
54:Alias=dbus-org.freedesktop.network1.service

systemd-resolved.service.in
55:Alias=dbus-org.freedesktop.resolve1.service

```

We should create dbus aliases for them too when they are enabled.
