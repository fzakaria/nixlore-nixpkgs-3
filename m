From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 200 nixos-containers
Date: Sun, 24 Apr 2022 20:51:01 +0000
Message-ID: <67970.c1107916067@nixpkgs.nixlore.dev>
In-Reply-To: <67970@nixpkgs.nixlore.dev>
References: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-1107916067
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To configure dbus-broker in systemd, you need to alias `dbus.service`

```
systemd.packages = [ pkgs.dbus-broker ];
systemd.services.dbus-broker.aliases = [ "dbus.service" ];
systemd.user.services.dbus-broker.aliases = [ "dbus.service" ];
```
These ^, would properly alias dbus.service to dbus-broker. But don't add the `…enable = false;` items those would mask dbus.service.

Unfortunately, dbus-broker fails to start with:
```
Apr 24 22:15:10 nixos dbus-broker-launch[183]: Missing configuration file in /usr/share/dbus-1/system.conf +1: /usr/share/dbus-1/system.conf
```
I guess the .service unit file needs to be patched to use `--config-file=/etc/dbus-1/system.conf`.
