From: "mogria" <mogria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Mon, 09 Sep 2019 22:28:08 +0000
Message-ID: <22014.c529691687@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-529691687
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wifi works but the following option needs to be enabled for the wireless driver to be installed:

    hardware.enableRedistributableFirmware = true;
    # networking.wireless.enable = true; # for wpa_supplicant

*(you probably also need to allow non-free/proprietary packages for this to work)*

After running `nixos-rebuild swich` and rebooting the interface `wlan0` showed up on my raspberry pi when running `ifconfig`

I found this on the NixOS Community Wiki: https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi
