From: "ertw" <ertw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ wifi does not work until the service is restarted
Date: Thu, 26 Mar 2020 19:22:46 +0000
Message-ID: <82462.c604634627@nixpkgs.nixlore.dev>
In-Reply-To: <82462@nixpkgs.nixlore.dev>
References: <82462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82462#issuecomment-604634627
X-GitHub-Login: ertw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, `systemd.services.iwd.serviceConfig.Restart = "always";` does seem to solve my problem-  the device is now connecting reliably to wifi and I can SSH into it without needing a display.

I'd like to leave this issue open for now though, as there is something causing both `iwd` and `wpa_supplicant` to crash on initial startup. Ideally we could discover what this is, and correctly solve for it rather than just restarting the service.

Here is what I believe to be the minimal config for working WLAN on the Raspberry Pi 3 B+:

```
{ config, pkgs, lib, ... }:
{
  systemd.services.iwd.serviceConfig.Restart = "always";
  hardware = {
    enableRedistributableFirmware = true;
    firmware = [ pkgs.wireless-regdb ];
  };
  networking = {
    useDHCP = false;
    interfaces.wlan0.useDHCP = true;
    networkmanager.wifi.backend = "iwd";
    wireless.iwd.enable = true;
  };
  boot = {
    extraModprobeConfig = ''
      options cfg80211 ieee80211_regdom="US"
    '';
  };
  system = {
    stateVersion = "19.09";
  };
}
```
