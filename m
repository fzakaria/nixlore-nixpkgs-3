From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Wed, 19 Sep 2018 20:02:01 +0000
Message-ID: <32045.c422938997@nixpkgs.nixlore.dev>
In-Reply-To: <32045@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-422938997
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Hi Ben,

 

I did the same on my side. irsend never returned an error. The journal tells following:

# systemctl stop lircd.socket lircd.service

Sep 19 21:46:14 ws10 systemd[1]: Closed LIRC daemon socket.
Sep 19 21:46:14 ws10 systemd[1]: Stopping LIRC daemon service...
Sep 19 21:46:14 ws10 lircd-0.10.1[1735]: Notice: caught signal
Sep 19 21:46:14 ws10 lircd[1735]: lircd-0.10.1[1735]: Notice: caught signal
Sep 19 21:46:14 ws10 systemd[1]: Stopped LIRC daemon service.

 

# systemctl start lircd.socket

Sep 19 21:46:41 ws10 systemd[1]: Starting LIRC daemon socket.
Sep 19 21:46:41 ws10 systemd[1]: Listening on LIRC daemon socket.

 

# irsend send_once harmony_kls_vdr_1.6 Up

Sep 19 21:46:56 ws10 irsend[2175]: lirc_command_run: Sending: send_once harmony_kls_vdr_1.6 Up
Sep 19 21:46:56 ws10 systemd[1]: Started LIRC daemon service.
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Info: lircd:  Opening log, level: Info
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Version: lircd 0.10.1
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: System info: Linux ws10 4.14.70 #1-NixOS SMP Sat Sep 15 07:45:37 UTC 2018 x86_64 GNU/Linux
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Info: Initial device: product=0x6015
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Info: Initial device: product=0x6015
Sep 19 21:46:56 ws10 lircd[2176]: lircd-0.10.1[2176]: Info: lircd:  Opening log, level: Info
Sep 19 21:46:56 ws10 lircd[2176]: lircd-0.10.1[2176]: Notice: Using systemd fd
Sep 19 21:46:56 ws10 lircd[2176]: lircd-0.10.1[2176]: Info: Using remote: harmony_kls_vdr_1.6.
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: driver: ftdi
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: output: /var/run/lirc/lircd
Sep 19 21:46:56 ws10 lircd[2176]: lircd-0.10.1[2176]: Notice: lircd(ftdi) ready, using /var/run/lirc/lircd
Sep 19 21:46:56 ws10 lircd[2176]: lircd-0.10.1[2176]: Notice: accepted new client on /var/run/lirc/lircd
Sep 19 21:46:56 ws10 lircd[2176]: lircd-0.10.1[2176]: Info: Initializing FTDI: product=0x6015
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: nodaemon: 1
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: plugindir: /nix/store/igydwyvngdarn0qhpn0byc93gxh1avqr-lirc-0.10.1/lib/lirc/plugins
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: logfile: syslog
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: immediate-init: 0
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: permission: 666
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: driver-options:
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: pidfile: /var/run/lirc/lircd.pid
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: listen: 0
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: connect: (null)
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: userelease: 0
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: effective_user: (null)
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: release_suffix: _EVUP
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: allow_simulate: 0
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: repeat_max: 600
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: configfile: /nix/store/g5km6q3zr3yv3z6gbksbppqkc2wsxrdk-lircd.conf
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Options: dynamic_codes: (null)
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Current driver: ftdi
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Driver API version: 3
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Driver  version: 0.10.0
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Driver  info: See file:///nix/store/igydwyvngdarn0qhpn0byc93gxh1avqr-lirc-0.10.1/share/doc/lirc/plugindocs/ftdi.html
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Info: lircd:  Opening log, level: Info
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: Using systemd fd
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Info: Using remote: harmony_kls_vdr_1.6.
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: lircd(ftdi) ready, using /var/run/lirc/lircd
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Notice: accepted new client on /var/run/lirc/lircd
Sep 19 21:46:56 ws10 lircd-0.10.1[2176]: Info: Initializing FTDI: product=0x6015

Sep 19 21:46:57 ws10 irsend[2175]: lirc_command_run, state: 0, input: "BEGIN"
Sep 19 21:46:57 ws10 lircd[2176]: lircd-0.10.1[2176]: Info: removed client
Sep 19 21:46:57 ws10 irsend[2175]: lirc_command_run, state: 1, input: "send_once harmony_kls_vdr_1.6 Up"
Sep 19 21:46:57 ws10 irsend[2175]: lirc_command_run, state: 2, input: "SUCCESS"
Sep 19 21:46:57 ws10 irsend[2175]: lirc_command_run, state: 3, input: "END"

Sep 19 21:46:57 ws10 irsend[2175]: lirc_command_run: data:END, status:0
Sep 19 21:46:57 ws10 lircd-0.10.1[2176]: Info: removed client

 

# irsend send_once harmony_kls_vdr_1.6 Up
Sep 19 21:47:01 ws10 lircd[2176]: lircd-0.10.1[2176]: Notice: accepted new client on /var/run/lirc/lircd
Sep 19 21:47:01 ws10 lircd[2176]: lircd-0.10.1[2176]: Info: hwftdi_init: Already initialised
Sep 19 21:47:01 ws10 lircd-0.10.1[2176]: Notice: accepted new client on /var/run/lirc/lircd
Sep 19 21:47:01 ws10 irsend[2182]: lirc_command_run: Sending: send_once harmony_kls_vdr_1.6 Up
Sep 19 21:47:01 ws10 lircd-0.10.1[2176]: Info: hwftdi_init: Already initialised
Sep 19 21:47:01 ws10 irsend[2182]: lirc_command_run, state: 0, input: "BEGIN"
Sep 19 21:47:01 ws10 lircd[2176]: lircd-0.10.1[2176]: Info: removed client
Sep 19 21:47:01 ws10 irsend[2182]: lirc_command_run, state: 1, input: "send_once harmony_kls_vdr_1.6 Up"
Sep 19 21:47:01 ws10 irsend[2182]: lirc_command_run, state: 2, input: "SUCCESS"
Sep 19 21:47:01 ws10 irsend[2182]: lirc_command_run, state: 3, input: "END"
Sep 19 21:47:01 ws10 irsend[2182]: lirc_command_run: data:END, status:0
Sep 19 21:47:01 ws10 lircd-0.10.1[2176]: Info: removed client

 

Could you please check in your journal why lircd denies your second irsend.

 

Does lircd behaviour different when /run/lirc is setuped during ExecStartPre?

 

Best regards

Christian

 

Gesendet: Mittwoch, 19. September 2018 um 00:49 Uhr
Von: "Ben Wolsieffer" <notifications@github.com>
An: NixOS/nixpkgs <nixpkgs@noreply.github.com>
Cc: "Christian Kögler" <ck3d@gmx.de>, Author <author@noreply.github.com>
Betreff: Re: [NixOS/nixpkgs] initial NixOS module for LIRC (#32045)

This reproduces the problem on my system:

# systemctl stop lircd.socket lircd.service
# rm -r /run/lirc
# systemctl start lircd.socket
# ls -la /run/lirc
total 0
drwxr-xr-x  2 root root  60 Sep 18 18:47 .
drwxr-xr-x 20 root root 540 Sep 18 18:47 ..
srw-rw----  1 lirc lirc   0 Sep 18 18:47 lircd
# irsend send_once ...
Error running command: Protocol error
# ls -la /run/lirc
total 0
drwxr-xr-x  2 root root  60 Sep 18 18:47 .
drwxr-xr-x 20 root root 540 Sep 18 18:47 ..
srw-rw----  1 lirc lirc   0 Sep 18 18:47 lircd
# irsend send_once ...
do_connect: could not connect to socket
connect: Connection refused
Cannot open socket /var/run/lirc/lircd: Connection refused

—
You are receiving this because you authored the thread.
Reply to this email directly, view it on GitHub, or mute the thread.
