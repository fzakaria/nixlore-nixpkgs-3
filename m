From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restarting network-manager.service breaks plasma-nm of running session
Date: Thu, 27 Dec 2018 17:42:52 +0000
Message-ID: <52984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52984
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When restarting `network-manager.service` (as done by `nixos-rebuild switch`) breaks the plasma-nm plasmoid of the running plasma session. I'm on **35C3** right now in case someone can help me debug this:

- the network plasmoid vanishes from the system tray
- restarting the plasma shell (`killall plasmashell && plasmashell`) brings back the icon, but not all previous working networking works again yet:
  - example: WLAN connection using WPA enterprise can't connect due to
    kernel: IPv6: ADDRCONF(NETDEV_UP): wlp3s0: link is not ready
    NetworkManager[12408]: <warn>  [1545925864.8391] device (wlp3s0): No agents were available for this request.
    NetworkManager[12408]: <warn>  [1545925864.8421] device (wlp3s0): Activation: failed for connection '35C3'
    kernel: IPv6: ADDRCONF(NETDEV_UP): wlp3s0: link is not ready
    kernel: IPv6: ADDRCONF(NETDEV_UP): wlp3s0: link is not ready
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: Do. Dez. 27 16:51:04 2018: Qt Warning: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: Warning: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"
    xsession[1622]: "Keine derartige Schnittstelle »org.freedesktop.DBus.Properties« des Objekts im Pfad /org/freedesktop/NetworkManager/ActiveConnection/3"

    *rough translation*: xsession[1622]: "No such interface »org.freedesktop.DBus.Properties« of object in path /org/freedesktop/NetworkManager/ActiveConnection/3"
- at the same time, connecting to the WLAN network works through `nmtui`. But this program does not access the secrets store

### Steps to reproduce

1. run a plasma session and connect to a network (preferably WLAN) using the networks applet with NetworkManager
1. `sudo systemctl restart network-manager.service`
1. see that the networks icon is gone from the system tray
1. `killall plasmashell && plasmashell`
1. see that the plasmoid is visible again, but connecting to a password-protected WLAN might now work

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.88, NixOS, 18.09.1814.33000fe7cab (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1814.33000fe7cab, nixos-unstable-19.03pre162671.44b02b52ea6"`
 - channels(spiollinux): `"home-manager-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52984
