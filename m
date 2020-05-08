From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: ship dbus system services
Date: Fri, 08 May 2020 12:04:26 +0000
Message-ID: <85855.c625783143@nixpkgs.nixlore.dev>
In-Reply-To: <85855@nixpkgs.nixlore.dev>
References: <85855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85855#issuecomment-625783143
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem that `dbus` somehow picks up the systemd `dbus` configuration; though I do not fully understand _how_

```
[arian@t490s:/run/current-system/sw]$ ls /run/current-system/sw/share/dbus-1/system.d/
avahi-dbus.conf      dbus-wpa_supplicant.conf       org.freedesktop.ColorManager.conf    org.freedesktop.import1.conf   org.freedesktop.ModemManager1.conf   org.freedesktop.resolve1.conf   org.freedesktop.UDisks2.conf
bluetooth.conf       nm-dispatcher.conf             org.freedesktop.GeoClue2.Agent.conf  org.freedesktop.locale1.conf   org.freedesktop.network1.conf        org.freedesktop.systemd1.conf   org.freedesktop.UPower.conf
bluetooth-mesh.conf  org.freedesktop.Accounts.conf  org.freedesktop.GeoClue2.conf        org.freedesktop.login1.conf    org.freedesktop.NetworkManager.conf  org.freedesktop.timedate1.conf
cups.conf            org.freedesktop.bolt.conf      org.freedesktop.hostname1.conf       org.freedesktop.machine1.conf  org.freedesktop.portable1.conf       org.freedesktop.timesync1.conf

```

it's just missing the `dbus-org.freedesktop.resolve1.service` when `systemd-resolved.service` is enabled
