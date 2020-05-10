From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrongly configured org.freedesktop.systemd1 service on user's dbus session with i3
Date: Sun, 10 May 2020 18:06:53 +0000
Message-ID: <87502.c626366453@nixpkgs.nixlore.dev>
In-Reply-To: <87502@nixpkgs.nixlore.dev>
References: <87502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87502#issuecomment-626366453
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the session running lightdm+i3, I can see:

```
$ ps aux | grep dbus-daemon
message+  1135  0.0  0.0   7744  4880 ?        Ss   May08   0:03 /nix/store/h3nn2hinxz83zf6yi2fgq9k4dindlvbn-dbus-1.12.16/bin/dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
cassou    1913  0.0  0.0   6440  2708 ?        Ss   May08   0:00 /run/current-system/sw/bin/dbus-daemon --syslog --fork --print-pid 5 --print-address 7 --session

$ ps aux | grep dbus-launch
cassou    1912  0.0  0.0   7396  2120 ?        S    May08   0:00 /nix/store/b7d9i2nh42089g5cybac8czv69v7q2gg-dbus-1.12.16-lib/bin/dbus-launch --exit-with-session /nix/store/jvqw2ymbf72yf18q2ly7gxzmykf4s52x-xsession-wrapper /nix/store/s5viq02wwq9bx5692fhpsdxb88v4nfcz-xsession

$ echo $DBUS_SESSION_BUS_ADDRESS
unix:abstract=/tmp/dbus-ENyOScjEok,guid=d0cd18da918d510a34b989a45eb5abb7
```

In the session running Gnome, I can see:

```
$ ps aux | grep dbus-daemon
message+  1179  0.0  0.0  10800  6360 ?        Ss   15:52   0:01 /nix/store/h3nn2hinxz83zf6yi2fgq9k4dindlvbn-dbus-1.12.16/bin/dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
cassou    1905  0.0  0.0   7264  4640 ?        Ss   15:52   0:00 /nix/store/h3nn2hinxz83zf6yi2fgq9k4dindlvbn-dbus-1.12.16/bin/dbus-daemon --session --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
cassou    2290  0.0  0.0   6224  3532 ?        S    15:52   0:00 /run/current-system/sw/bin/dbus-daemon --config-file=/nix/store/5dnkdk2dr4m52qxpskg84v5xi9in6108-at-spi2-core-2.36.0/share/defaults/at-spi2/accessibility.conf --nofork --print-address 3

$ ps aux | grep dbus-launch

$ echo $DBUS_SESSION_BUS_ADDRESS
unix:path=/run/user/1000/bus
```
