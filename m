From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: po4a build stuck in busyloop with services.sssd.enable
Date: Thu, 17 Oct 2019 21:13:02 +0000
Message-ID: <71296.c543364134@nixpkgs.nixlore.dev>
In-Reply-To: <71296@nixpkgs.nixlore.dev>
References: <71296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71296#issuecomment-543364134
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is inlined config that @jkarlson  posted above

```nix
{ pkgs, lib, ... }:
{
  imports = [ /etc/nixos/hardware-configuration.nix ];
  services.sssd.enable = true;
  boot.loader.grub = {
    enable = true;
    version = 2;
    devices = ["/dev/disk/by-id/ata-WDC_WD2003FYYS-02W0B0_WD-WMAY00609086"];
  };
  system.stateVersion = "19.03";
}
```
