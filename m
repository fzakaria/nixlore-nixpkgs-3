From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE shutting down when idle
Date: Thu, 10 Mar 2016 17:27:32 +0000
Message-ID: <13808.c194966862@nixpkgs.nixlore.dev>
In-Reply-To: <13808@nixpkgs.nixlore.dev>
References: <13808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13808#issuecomment-194966862
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, this part of log is really fishy:

```
kscreen.kded: Config saved on:  "/home/silvio/.local/share/kscreen/8face9386bd27118161153bc9198ce7d"
+ test 253 -eq 255
++ /nix/store/iq7nddbqqgv80h06zsrscj0pqnscam59-kconfig-5.19.0/bin/kreadconfig5 --file startkderc --group WaitForDrKonqi --key Enabled --default true
+ wait_drkonqi=true
+ test xtruex = xtruex
++ /nix/store/iq7nddbqqgv80h06zsrscj0pqnscam59-kconfig-5.19.0/bin/kreadconfig5 --file startkderc --group WaitForDrKonqi --key Timeout --default 900
+ wait_drkonqi_timeout=900
+ wait_drkonqi_counter=0
+ /nix/store/ckhjsf456gdlnbqrsnhcp6i2f5x72psv-qttools-5.5.1/bin/qdbus
+ /nix/store/y50jbamh4iw1nhgyi3xdxg14fd8hslpg-gnugrep-2.22/bin/grep '^[^w]*org.kde.drkonqi'
kscreen.kded: Change detected
+ echo 'startkde: Shutting down...'
startkde: Shutting down...
+ test -n 1109
+ kill 1109
+ /nix/store/h737hpza82cxrkwv1cdl384dm551q6ix-kinit-5.19.0/bin/kdeinit5_shutdown
klauncher: Exiting on signal 1
klauncher: Exiting on signal 11
KCrash: Application 'kdeinit5' crashing...
KCrash: Attempting to start /run/current-system/sw/lib/libexec/drkonqi from kdeinit
Warning: connect() failed: : No such file or directory
KCrash: Attempting to start /run/current-system/sw/lib/libexec/drkonqi directly
```

... but I certainly don't see the cause. I can't even decide if it just crashed or it tried to shut down and crashed during that.
