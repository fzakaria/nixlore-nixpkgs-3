From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: Use dbus socket unit shipped by upstream
Date: Wed, 20 May 2020 17:36:04 +0000
Message-ID: <88101.c631620668@nixpkgs.nixlore.dev>
In-Reply-To: <88101@nixpkgs.nixlore.dev>
References: <88101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88101#issuecomment-631620668
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My service looks fine but I don't have the env set
```
❯  systemctl --user cat dbus.socket
# /nix/store/h81xpkmcs4b5d1cmkgwwjkmzdd6x9zar-dbus-1.12.16/etc/systemd/user/dbus.socket
[Unit]
Description=D-Bus User Message Bus Socket

[Socket]
ListenStream=%t/bus
ExecStartPost=-/nix/store/fwaclgpjqbrz2dwq3alm49swzzrvv4p7-systemd-245.5/bin/systemctl --user set-environment DBUS_SESSION_BUS_ADDRESS=unix:path=%t/bus

# /nix/store/pbjz177csqxyi01g94sj7r50pfchr5fp-user-units/dbus.socket.d/overrides.conf
[Unit]

[Socket]


❯  systemctl --user status dbus.socket
● dbus.socket - D-Bus User Message Bus Socket
     Loaded: loaded (/nix/store/h81xpkmcs4b5d1cmkgwwjkmzdd6x9zar-dbus-1.12.16/etc/systemd/user/dbus.socket; indirect; vendor preset: enabled)
    Drop-In: /nix/store/pbjz177csqxyi01g94sj7r50pfchr5fp-user-units/dbus.socket.d
             └─overrides.conf
     Active: active (running) since Wed 2020-05-20 13:30:14 EDT; 4min 23s ago
   Triggers: ● dbus.service
     Listen: /run/user/1000/bus (Stream)
    Process: 7806 ExecStartPost=/nix/store/fwaclgpjqbrz2dwq3alm49swzzrvv4p7-systemd-245.5/bin/systemctl --user set-environment DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus (code=exited, status=0/SUCCESS)
     CGroup: /user.slice/user-1000.slice/user@1000.service/dbus.socket
❯  echo $DBUS_SESSION_BUS_ADDRESS

```
