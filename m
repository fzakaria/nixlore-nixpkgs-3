From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating a wifi hotspot doesn't work
Date: Fri, 06 Sep 2019 23:31:57 +0000
Message-ID: <67956.c529046122@nixpkgs.nixlore.dev>
In-Reply-To: <67956@nixpkgs.nixlore.dev>
References: <67956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67956#issuecomment-529046122
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've now switched to unstable with your stated versions of the relevant packages. Sadly it's still broken, the messages are rather more cryptic than before:
```
Sep 07 01:24:41 Ondolinde sudo[1868]: earendil : TTY=pts/1 ; PWD=/home/earendil ; USER=root ; COMMAND=/run/current-system/sw/bin/nmcli con up wifi-hotspot
Sep 07 01:24:41 Ondolinde sudo[1868]: pam_unix(sudo:session): session opened for user root by (uid=0)
Sep 07 01:24:41 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 07 01:24:41 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 07 01:24:44 Ondolinde kernel: refused connection: IN=enp0s25 OUT= MAC=74:46:a0:3b:3f:2d:30:7c:5e:03:a2:00:08:00 SRC=117.93.71.129 DST=213.124.164.223 LEN=40 TOS=0x00 PREC=0x00 TTL=49 ID=19454 PROTO=TCP SPT=24708 DPT=80 WINDOW=58251 RES=0x00 SYN URGP=0 
Sep 07 01:24:53 Ondolinde kernel: refused connection: IN=enp0s25 OUT= MAC=74:46:a0:3b:3f:2d:30:7c:5e:03:a2:00:08:00 SRC=159.203.199.14 DST=213.124.164.223 LEN=40 TOS=0x00 PREC=0x00 TTL=243 ID=54321 PROTO=TCP SPT=37236 DPT=8084 WINDOW=65535 RES=0x00 SYN URGP=0 
Sep 07 01:25:06 Ondolinde NetworkManager[820]: <warn>  [1567812306.8446] device (wlo1): Activation: (wifi) association took too long, failing activation
Sep 07 01:25:06 Ondolinde NetworkManager[820]: <warn>  [1567812306.8469] device (wlo1): Activation: failed for connection 'wifi-hotspot'
Sep 07 01:25:06 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 07 01:25:07 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 07 01:25:07 Ondolinde sudo[1868]: pam_unix(sudo:session): session closed for user root
```
Interestingly I found this post on r/NixOS as the first result when searching for `kernel: refused connection`: https://www.reddit.com/r/NixOS/comments/9wplyg/kernel_refused_connection_ineth0_in_system/
