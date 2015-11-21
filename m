From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modemmanager systemd service missing?
Date: Sat, 21 Nov 2015 23:37:38 +0000
Message-ID: <11197.c158690843@nixpkgs.nixlore.dev>
In-Reply-To: <11197@nixpkgs.nixlore.dev>
References: <11197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11197#issuecomment-158690843
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
grep -i network /etc/nixos -R
/etc/nixos/modules/network-wifi.nix:  networking.wireless.enable = false;
/etc/nixos/modules/network-wifi.nix:  networking.networkmanager.enable = true;
```
```
# systemctl | grep -i network-manager
  network-manager.service                                                                  loaded active running   Network Manager
```
```
# systemctl |grep -i modem
<empty> - that's why I thought it's not loaded
```
```
systemctl status ModemManager
● ModemManager.service - Modem Manager
   Loaded: loaded (/nix/store/lq10njq3fdwdjhwhkx5jpz9swx6mwcsm-ModemManager-1.4.6/etc/systemd/system/ModemManager.service)
   Active: inactive (dead)
```
after manual `systemctl start` it's working.

Looks like it's not enabled by default?
