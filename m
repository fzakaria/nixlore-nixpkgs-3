From: "xaduha" <xaduha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acsccid: init at 1.1.6
Date: Sat, 18 May 2019 05:36:29 +0000
Message-ID: <49900.c493650248@nixpkgs.nixlore.dev>
In-Reply-To: <49900@nixpkgs.nixlore.dev>
References: <49900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49900#issuecomment-493650248
X-GitHub-Login: xaduha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 

````
[one@nixos:/etc/nixos]$ sudo systemctl status pcscd
● pcscd.service - PCSC-Lite daemon
   Loaded: loaded (/nix/store/ckrsr2h7ndvpkn2kqbfwjr8prcfgimca-unit-pcscd.service/pcscd.service; linked; vendor preset: enabled)
   Active: active (running) since Sat 2019-05-18 08:24:11 MSK; 4min 55s ago
 Main PID: 2401 (pcscd)
    Tasks: 3 (limit: 4915)
   Memory: 1.5M
   CGroup: /system.slice/pcscd.service
           └─2401 /nix/store/v8xvfzn5y89dv15v2ckp6gzj0fdjma8c-pcsclite-1.8.24-bin/sbin/pcscd -f -x -c /nix/store/m473zkmvjwmdg7np23hg9m96fqzz7dag-reader.conf

May 18 08:24:11 nixos pcscd[2401]: 00000000 ccid_usb.c:751:OpenUSBByName() Can't claim interface 1/4: LIBUSB_ERROR_BUSY
May 18 08:24:11 nixos pcscd[2401]: 00000217 ifdhandler.c:204:CreateChannelByNameOrChannel() failed
May 18 08:24:11 nixos pcscd[2401]: 00000022 readerfactory.c:1106:RFInitializeReader() Open Port 0x200000 Failed (usb:072f/2200:libudev:0:/dev/bus/usb/001/004)
May 18 08:24:11 nixos pcscd[2401]: 00000006 readerfactory.c:376:RFAddReader() ACS ACR122U init failed.
May 18 08:24:11 nixos pcscd[2401]: 00000084 hotplug_libudev.c:524:HPAddDevice() Failed adding USB device: ACS ACR122U
May 18 08:24:11 nixos pcscd[2401]: 00031364 ccid_usb.c:653:OpenUSBByName() Can't claim interface 1/4: LIBUSB_ERROR_BUSY
May 18 08:24:11 nixos pcscd[2401]: 00000248 ifdhandler.c:150:CreateChannelByNameOrChannel() failed
May 18 08:24:11 nixos pcscd[2401]: 00000008 readerfactory.c:1106:RFInitializeReader() Open Port 0x200000 Failed (usb:072f/2200:libudev:0:/dev/bus/usb/001/004)
May 18 08:24:11 nixos pcscd[2401]: 00000003 readerfactory.c:376:RFAddReader() ACS ACR122U init failed.
May 18 08:24:11 nixos pcscd[2401]: 00000048 hotplug_libudev.c:534:HPAddDevice() Failed adding USB device: ACS ACR122U
````

pkgs.acsccid doesn't work for me on latest NixOS. Can make it work in Docker easily though, so I don't think it's a problem with my setup, something is up with the plugin.

I have

````
services.pcscd.enable = true;
services.pcscd.plugins = [ pkgs.ccid pkgs.acsccid ];
````

in my config.
