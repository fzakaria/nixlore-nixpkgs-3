From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager: Error: Failed to add '<ssid>' connection: Insufficient privileges.
Date: Sat, 29 Aug 2015 17:24:32 +0000
Message-ID: <9532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9532
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing
```
$ nmcli con add con-name <ssid> ifname wlp1s0 type wifi ssid <ssid>
```
or using the nm-applet, I get the "Insufficient privileges" error.

I'm a member of the networkmanager (gid = 57) group and I'm running network manager with:
``` nix
networking.networkmanager.enable = true;
```
Nothing in the log.  Used to work fine with GNOME3.

Cc @lethalman @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9532
