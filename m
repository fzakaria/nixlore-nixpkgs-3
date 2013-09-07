From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce suspend hibernate gone
Date: Sat, 07 Sep 2013 18:14:17 +0000
Message-ID: <940.c24006580@nixpkgs.nixlore.dev>
In-Reply-To: <940@nixpkgs.nixlore.dev>
References: <940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/940#issuecomment-24006580
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you are right. Here is the verbose log:

```
greyblade /nix/store/y8495a01qvsnrc9x33p30kcpagslpb93-upower-0.9.19 ]$ sudo ./libexec/upowerd -v
 Starting upowerd version 0.9.19
 excuting command: /nix/store/dnq3822f5nl66zfi8wvwgj0hcxfd4b9h-pm-utils-1.4.1/bin/pm-is-supported --suspend
 excuting command: /nix/store/dnq3822f5nl66zfi8wvwgj0hcxfd4b9h-pm-utils-1.4.1/bin/pm-is-supported --hibernate
 daemon now coldplug
 registering subsystem : power_supply
 taking a guess for power supply scope
 object path = /org/freedesktop/UPower/devices/line_power_ADP1
 added native-path: /sys/devices/LNXSYSTM:00/LNXSYBUS:00/ACPI0003:00/power_supply/ADP1

 added /sys/devices/LNXSYSTM:00/LNXSYBUS:00/ACPI0003:00/power_supply/ADP1
 taking a guess for power supply scope
 using present voltage (alternate)
 invalid char ''
 energy_full (5.440000) is greater than energy_full_design (0.001000)
 guessing battery state 'fully-charged': AC present: 1, AC online: 1
 object path = /org/freedesktop/UPower/devices/battery_BAT1
 using present voltage (alternate)
 guessing battery state 'fully-charged': AC present: 1, AC online: 1
 added native-path: /sys/devices/LNXSYSTM:00/LNXSYBUS:00/PNP0A08:00/device:01/PNP0C09:00/PNP0C0A:00/power_supply/BAT1

 using id: 0
 loading 1286 items of data from /var/lib/upower/history-rate-0.dat
 loading 257 items of data from /var/lib/upower/history-charge-0.dat
 loading 796 items of data from /var/lib/upower/history-time-full-0.dat
 loading 494 items of data from /var/lib/upower/history-time-empty-0.dat
 saving in 600 seconds
 added /sys/devices/LNXSYSTM:00/LNXSYBUS:00/PNP0A08:00/device:01/PNP0C09:00/PNP0C0A:00/power_supply/BAT1
 registering subsystem : usb
 failed to coldplug /sys/devices/pci0000:00/0000:00:1c.4/0000:03:00.0/usb1
libgcc_s.so.1 must be installed for pthread_cancel to work
```
