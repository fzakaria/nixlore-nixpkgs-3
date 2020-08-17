From: "dps-910" <dps-910@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: init at 2020-03-05
Date: Mon, 17 Aug 2020 11:26:13 +0000
Message-ID: <82032.c674825022@nixpkgs.nixlore.dev>
In-Reply-To: <82032@nixpkgs.nixlore.dev>
References: <82032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82032#issuecomment-674825022
X-GitHub-Login: dps-910
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I am a new user of NixOS, I can't seem to get this working with my wifi adapter which is an Archer T4U V3.
I have tried `boot.extraModulePackages = with config.boot.kernelPackages; [ rtl88x2bu ];` and I got the error `undefined variable 'rtl88x2bu'`, I am not sure whether I am doing anything wrong. I tried enabling nixos-unstable channel and putting `unstable rtl88x2bu`, but that hasn't worked either. The only thing that did work for me was `nix-env -i rtl88x2bu`. The driver installed, but I still can't connect to my wifi.
Here is my ifconfig and wpa_supplicant
```
ifconfig
eno1: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 10.42.0.86  netmask 255.255.255.0  broadcast 10.42.0.255
        inet6 fe80::5ef9:ddff:fe70:c674  prefixlen 64  scopeid 0x20<link>
        ether 5c:f9:dd:70:c6:74  txqueuelen 1000  (Ethernet)
        RX packets 5523  bytes 4434095 (4.2 MiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 4509  bytes 612492 (598.1 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0
        device interrupt 20  memory 0xf7c00000-f7c20000  

lo: flags=73<UP,LOOPBACK,RUNNING>  mtu 65536
        inet 127.0.0.1  netmask 255.0.0.0
        inet6 ::1  prefixlen 128  scopeid 0x10<host>
        loop  txqueuelen 1000  (Local Loopback)
        RX packets 2704  bytes 241056 (235.4 KiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 2704  bytes 241056 (235.4 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

wpa_supplicant service
● wpa_supplicant.service - WPA Supplicant
   Loaded: loaded (/nix/store/b98pwgf69iwlgr2131sy9bp3sgq69g1h-unit-wpa_supplicant.service/wpa_supplicant.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Mon 2020-08-17 12:08:26 BST; 17min ago
  Process: 715 ExecStart=/nix/store/fl0z9il4s3q557pnchnn18xfyf43x1cd-unit-script-wpa_supplicant-start (code=exited, status=255/EXCEPTION)
 Main PID: 715 (code=exited, status=255/EXCEPTION)
       IP: 0B in, 0B out
      CPU: 7ms

Aug 17 12:08:26 nixos fl0z9il4s3q557pnchnn18xfyf43x1cd-unit-script-wpa_supplicant-start[715]:   -q = decrease debugging verbosity (-qq even less)
Aug 17 12:08:26 nixos fl0z9il4s3q557pnchnn18xfyf43x1cd-unit-script-wpa_supplicant-start[715]:   -s = log output to syslog instead of stdout
Aug 17 12:08:26 nixos fl0z9il4s3q557pnchnn18xfyf43x1cd-unit-script-wpa_supplicant-start[715]:   -t = include timestamp in debug messages
Aug 17 12:08:26 nixos fl0z9il4s3q557pnchnn18xfyf43x1cd-unit-script-wpa_supplicant-start[715]:   -u = enable DBus control interface
Aug 17 12:08:26 nixos fl0z9il4s3q557pnchnn18xfyf43x1cd-unit-script-wpa_supplicant-start[715]:   -v = show version
Aug 17 12:08:26 nixos fl0z9il4s3q557pnchnn18xfyf43x1cd-unit-script-wpa_supplicant-start[715]:   -W = wait for a control interface monitor before starting
Aug 17 12:08:26 nixos fl0z9il4s3q557pnchnn18xfyf43x1cd-unit-script-wpa_supplicant-start[715]: example:
Aug 17 12:08:26 nixos fl0z9il4s3q557pnchnn18xfyf43x1cd-unit-script-wpa_supplicant-start[715]:   wpa_supplicant -Dnl80211 -iwlan0 -c/etc/wpa_supplicant.conf
Aug 17 12:08:26 nixos systemd[1]: wpa_supplicant.service: Main process exited, code=exited, status=255/EXCEPTION
Aug 17 12:08:26 nixos systemd[1]: wpa_supplicant.service: Failed with result 'exit-code'.
```
