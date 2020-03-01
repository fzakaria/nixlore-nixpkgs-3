From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra failing to start on 16.03
Date: Sun, 01 Mar 2020 08:07:58 +0000
Message-ID: <14540.c593068760@nixpkgs.nixlore.dev>
In-Reply-To: <14540@nixpkgs.nixlore.dev>
References: <14540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14540#issuecomment-593068760
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a similar issue after starting xpra.
```
[mjlbach@nixos:~/Repositories/GibsonEnvV2]$ cat /run/user/1000/xpra/:3.log
2020-03-01 00:03:59,762 cannot use uinput for virtual devices:
2020-03-01 00:03:59,763  [Errno 19] Failed to open the uinput device: No such device

X.Org X Server 1.20.7
X Protocol Version 11, Revision 0
Build Operating System: Linux 4.19.92 x86_64
Current Operating System: Linux nixos 4.19.106 #1-NixOS SMP Mon Feb 24 07:34:54 UTC 2020 x86_64
Kernel command line: BOOT_IMAGE=(hd2,gpt5)//kernels/454ar0mw1pjylarz448siildaxib5ml9-linux-4.19.106-bzImage systemConfig=/nix/store/czm2lckhikgw06mpikxn6vd6rcp129y5-nixos-system-nixos-19.09.2163.d0b3ab3b249 init=/nix/store/czm2lckhikgw06mpikxn6vd6rcp129y5-nixos-system-nixos-19.09.2163.d0b3ab3b249/init loglevel=4
Build Date: 13 January 2020  10:57:44PM

Current version of pixman: 0.38.4
        Before reporting problems, check http://wiki.x.org
        to make sure that you have the latest version.
Markers: (--) probed, (**) from config file, (==) default setting,
        (++) from command line, (!!) notice, (II) informational,
        (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
(++) Log file: "/run/user/1000/xpra/Xorg.:3.log", Time: Sun Mar  1 00:03:59 2020
(++) Using config file: "/nix/store/kk0jcmq3r5j50ihvz0cj9zlx3k67y9hw-xpra-3.0.6/etc/xpra/xorg.conf"
(==) Using system config directory "/nix/store/wa73k9mvspylka2c224waq626z4x4ss4-xorg-server-1.20.7/share/X11/xorg.conf.d"
(EE)
Fatal server error:
(EE) no screens found(EE)
(EE)
Please consult the The X.Org Foundation support
         at http://wiki.x.org
 for help.
(EE) Please also check the log file at "/run/user/1000/xpra/Xorg.:3.log" for additional information.
(EE)
(EE) Server terminated with error (1). Closing log file.
2020-03-01 00:04:02,789 Error: failed to connect to display :3
2020-03-01 00:04:02,789  could not connect to X server on display ':3' after 3 seconds

[mjlbach@nixos:~/Repositories/GibsonEnvV2]$
```
