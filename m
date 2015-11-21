From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modemmanager systemd service missing?
Date: Sat, 21 Nov 2015 23:40:32 +0000
Message-ID: <11197.c158691051@nixpkgs.nixlore.dev>
In-Reply-To: <11197@nixpkgs.nixlore.dev>
References: <11197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11197#issuecomment-158691051
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be auto activated if something tries to
access org.freedesktop.ModemManager1 . Also it should be renamed to
modem-manager.

On Sun, Nov 22, 2015 at 12:37 AM, Tomasz Czyż notifications@github.com
wrote:

> grep -i network /etc/nixos -R
> /etc/nixos/modules/network-wifi.nix:  networking.wireless.enable = false;
> /etc/nixos/modules/network-wifi.nix:  networking.networkmanager.enable = true;
>
> # systemctl | grep -i network-manager
>
>   network-manager.service                                                                  loaded active running   Network Manager
>
> # systemctl |grep -i modem
>
> <empty> - that's why I thought it's not loaded
>
> systemctl status ModemManager
> ● ModemManager.service - Modem Manager
>    Loaded: loaded (/nix/store/lq10njq3fdwdjhwhkx5jpz9swx6mwcsm-ModemManager-1.4.6/etc/systemd/system/ModemManager.service)
>    Active: inactive (dead)
>
> after manual systemctl start it's working.
>
> Looks like it's not enabled by default?
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/11197#issuecomment-158690843.

##

NixOS Linux http://nixos.org
