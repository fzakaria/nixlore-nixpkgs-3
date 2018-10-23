From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: timedatectl doesn't accurately reflect if a given NTP service is running
Date: Tue, 23 Oct 2018 20:38:43 +0000
Message-ID: <48917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48917
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

By default, `timedatectl` has a field describing the current status of the running NTP service on the machine; however, if using `ntpd` or `chronyd` for example, this information is not available:

```
$ timedatectl
               Local time: Tue 2018-10-23 15:37:55 CDT
           Universal time: Tue 2018-10-23 20:37:55 UTC
                 RTC time: Tue 2018-10-23 20:37:55
                Time zone: America/Chicago (CDT, -0500)
System clock synchronized: yes
              NTP service: N/A
          RTC in local TZ: no
```

### Steps to reproduce

`timedatectl` with any NTP service will not actually tell you if it's enabled or not, but it should.

## Fixing it

Luckily there is a very easy way to fix this: the man page for [systemd-timedated.service](https://www.freedesktop.org/software/systemd/man/systemd-timedated.service.html) and [timedatectl](https://www.freedesktop.org/software/systemd/man/timedatectl.html) describe the environment variable `SYSTEMD_TIMEDATED_NTP_SERVICES`, which is a colon-separated list of systemd service names, representing running NTP services themselves.

`SYSTEMD_TIMEDATED_NTP_SERVICES` must be set in the environment of `systemd-timedated.service`, which is luckily packaged up nicely for us, of course.

Therefore, every single NTP service simply needs to set its service name as the value of `SYSTEMD_TIMEDATED_NTP_SERVICES`, and in return `timedatectl` will show the proper output (in the below example, my system is running `chronyd`):

```
$ systemctl status chronyd.service                                                                                                                  /etc/nixos/nixpkgs
● chronyd.service - chrony NTP daemon
   Loaded: loaded (/nix/store/dfjjzcplrn2i44chyg7jif5xii7xnx4p-unit-chronyd.service/chronyd.service; enabled; vendor preset: enabled)
   Active: active (running) since Wed 2018-10-17 19:48:13 CDT; 5 days ago
 Main PID: 105137 (chronyd)
    Tasks: 1 (limit: 19660)
   Memory: 11.4M
   CGroup: /system.slice/chronyd.service
           └─105137 /nix/store/jdb3v4g17nbxqdl6vlvfc25f1ydkcc6l-chrony-3.3/bin/chronyd -n -m -u chrony -f /nix/store/14z3hdpp8ahzsv0qqymhiicn27lh13nn-chrony.conf
...

$ timedatectl                                                                                                                                       /etc/nixos/nixpkgs
               Local time: Tue 2018-10-23 15:47:00 CDT
           Universal time: Tue 2018-10-23 20:47:00 UTC
                 RTC time: Tue 2018-10-23 20:47:00
                Time zone: America/Chicago (CDT, -0500)
System clock synchronized: yes
              NTP service: active
          RTC in local TZ: no
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48917
