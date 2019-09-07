From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating a wifi hotspot doesn't work
Date: Sat, 07 Sep 2019 07:15:07 +0000
Message-ID: <67956.c529081600@nixpkgs.nixlore.dev>
In-Reply-To: <67956@nixpkgs.nixlore.dev>
References: <67956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67956#issuecomment-529081600
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log updated with NetworkManager logging messages set to debug:
```
Sep 07 09:12:28 Ondolinde sudo[5196]: earendil : TTY=pts/6 ; PWD=/home/earendil ; USER=root ; COMMAND=/run/current-system/sw/bin/nmcli con up wifi-hotspot ifname wlo1
Sep 07 09:12:28 Ondolinde sudo[5196]: pam_unix(sudo:session): session opened for user root by (uid=0)
Sep 07 09:12:28 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 07 09:12:28 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 07 09:12:28 Ondolinde NetworkManager[820]: <info>  [1567840348.8357] device (wlo1): supplicant interface state: disconnected -> disabled
Sep 07 09:12:28 Ondolinde NetworkManager[820]: <info>  [1567840348.8358] device (wlo1): supplicant interface state: disabled -> disconnected
Sep 07 09:12:28 Ondolinde NetworkManager[820]: <info>  [1567840348.8369] device (wlo1): Activation: (wifi) access point 'wifi-hotspot' has security, but secrets are required.
Sep 07 09:12:28 Ondolinde NetworkManager[820]: <info>  [1567840348.8399] device (wlo1): Activation: (wifi) connection 'wifi-hotspot' has security, and secrets exist.  No new secrets needed.
Sep 07 09:12:28 Ondolinde NetworkManager[820]: <info>  [1567840348.8541] device (wlo1): supplicant interface state: disconnected -> scanning
Sep 07 09:12:28 Ondolinde NetworkManager[820]: <debug> [1567840348.8541] device[0x189aed0] (wlo1): wifi-scan: scanning-state: scanning
Sep 07 09:12:32 Ondolinde NetworkManager[820]: <debug> [1567840352.1952] device[0x189aed0] (wlo1): wifi-scan: scan-done callback: successful
Sep 07 09:12:33 Ondolinde kernel: refused connection: IN=enp0s25 OUT= MAC=74:46:a0:3b:3f:2d:30:7c:5e:03:a2:00:08:00 SRC=185.175.93.14 DST=213.124.164.223 LEN=40 TOS=0x00 PREC=0x00 TTL=246 ID=62794 PROTO=TCP SPT=58229 DPT=44455 WINDOW=1024 RES=0x00 SYN URGP=0 
Sep 07 09:12:37 Ondolinde NetworkManager[820]: <debug> [1567840357.8446] device[0x189aed0] (wlo1): wifi-scan: scanning requested but not allowed at this time
Sep 07 09:12:37 Ondolinde NetworkManager[820]: <debug> [1567840357.8447] device[0x189aed0] (wlo1): wifi-scan: scheduled in 33 seconds (interval now 33 seconds)
Sep 07 09:12:40 Ondolinde NetworkManager[820]: <debug> [1567840360.4138] device[0x189aed0] (wlo1): wifi-scan: scan-done callback: successful
Sep 07 09:12:40 Ondolinde kernel: refused connection: IN=enp0s25 OUT= MAC=74:46:a0:3b:3f:2d:30:7c:5e:03:a2:00:08:00 SRC=218.65.5.176 DST=213.124.164.223 LEN=40 TOS=0x00 PREC=0x00 TTL=240 ID=63446 PROTO=TCP SPT=43156 DPT=445 WINDOW=1024 RES=0x00 SYN URGP=0 
Sep 07 09:12:48 Ondolinde NetworkManager[820]: <debug> [1567840368.7841] device[0x189aed0] (wlo1): wifi-scan: scan-done callback: successful
Sep 07 09:12:53 Ondolinde NetworkManager[820]: <warn>  [1567840373.8446] device (wlo1): Activation: (wifi) association took too long, failing activation
Sep 07 09:12:53 Ondolinde NetworkManager[820]: <warn>  [1567840373.8466] device (wlo1): Activation: failed for connection 'wifi-hotspot'
```
