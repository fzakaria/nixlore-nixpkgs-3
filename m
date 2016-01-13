From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 15.09 branch wifi failure (regression)
Date: Wed, 13 Jan 2016 12:47:41 +0000
Message-ID: <12361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12361
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wifi module doesn't work when using the latest stable 15.04 ISO: https://nixos.org/releases/nixos/15.09/nixos-15.09.911.53286a8/nixos-graphical-15.09.911.53286a8-x86_64-linux.iso

However using the older 15.04 ISO: https://nixos.org/releases/nixos/15.09/nixos-15.09.706.45128de/nixos-graphical-15.09.706.45128de-x86_64-linux.iso the wifi works again. (Also wifi works on Ubuntu)

The problem is the iwlwifi kernel module cannot start.

On the journalctl, I get a message like: `iwlwifi Failed to start init ucode -110`. The radio is not blocked.

Wifi hardware is: `Intel Corporation Wireless 7265 (rev 59)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12361
