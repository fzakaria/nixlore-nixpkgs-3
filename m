From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Wed, 19 Sep 2018 20:46:25 +0000
Message-ID: <32045.c422952368@nixpkgs.nixlore.dev>
In-Reply-To: <32045@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-422952368
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I suspect that RuntimeDirectory and RuntimeDirectoryPreserve is both set.

Can you prepare a PR which fixes that issue?

Am 19. September 2018 22:20:31 MESZ schrieb Ben Wolsieffer <notifications@github.com>:
>This is the log after the first connection. Systemd tries to restart
>the service after it fails so this is printed multiple times. The
>second connection fails with `Connection refused` because systemd
>refuses to start the service after it has failed too many times.
>```
>Sep 19 16:13:58 Roomba systemd[1]: Started LIRC daemon service.
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Info: lircd:  Opening log,
>level: Info
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Version: lircd
>0.10.1
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: System info: Linux
>Roomba 4.14.50 #1-NixOS SMP PREEMPT Thu Jan 1 00:00:01 UTC 1970 aarch64
>GNU/Linux
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Info: Initial device:
>/dev/lirc0
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Info: Initial device:
>/dev/lirc0
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options: driver:
>default
>Sep 19 16:13:58 Roomba lircd[16525]: lircd-0.10.1[16525]: Info: lircd: 
>Opening log, level: Info
>Sep 19 16:13:58 Roomba lircd[16525]: can't open or create
>/var/run/lirc/lircd.pid: Permission denied
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options: output:
>/var/run/lirc/lircd
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options: nodaemon:
>1
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options: plugindir:
>/nix/store/4yl5yqmvnbm8yxz9mxna31z6mf3ssx8f-lirc-0.10.1/lib/lirc/plugins
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options: logfile:
>syslog
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options:
>immediate-init: 0
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options:
>permission: 666
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options:
>driver-options:
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options: pidfile:
>/var/run/lirc/lircd.pid
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options: listen: 0
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options: connect:
>(null)
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options:
>userelease: 0
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options:
>effective_user: (null)
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options:
>release_suffix: _EVUP
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options:
>allow_simulate: 0
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options:
>repeat_max: 600
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options:
>configfile: /nix/store/x8gl0zajkf1q8y569qfiirz7g1hfhnbd-lircd.conf
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Options:
>dynamic_codes: (null)
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Current driver:
>default
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Driver API version:
>3
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Driver  version:
>0.10.0
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Notice: Driver  info: See
>file:///nix/store/4yl5yqmvnbm8yxz9mxna31z6mf3ssx8f-lirc-0.10.1/share/doc/lirc/plugindocs/default.html
>Sep 19 16:13:58 Roomba lircd-0.10.1[16525]: Info: lircd:  Opening log,
>level: Info
>Sep 19 16:13:58 Roomba systemd[1]: lircd.service: Main process exited,
>code=exited, status=1/FAILURE
>Sep 19 16:13:58 Roomba systemd[1]: lircd.service: Failed with result
>'exit-code'.
>```
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-422944488

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
