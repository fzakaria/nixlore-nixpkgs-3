From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Mon, 13 Apr 2020 08:04:41 +0000
Message-ID: <85043.c612798498@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-612798498
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found startup error:
```
апр 13 11:01:02 ___ systemd[1]: httpd.service: Main process exited, code=dumped, status=11/SEGV
апр 13 11:01:02 ___ systemd[1]: httpd.service: Failed with result 'core-dump'.
апр 13 11:01:02 ___ systemd[1]: httpd.service: Consumed 217ms CPU time, received 1.1K IP traffic, sent 8.7K IP traffic.
апр 13 11:01:02 ___ systemd-coredump[1043]: Process 676 (httpd) of user 54 dumped core.
апр 13 11:01:07 ___ systemd[1]: httpd.service: Scheduled restart job, restart counter is at 1.
апр 13 11:01:07 ___ systemd[1]: Stopped Apache HTTPD.
апр 13 11:01:07 ___ systemd[1]: httpd.service: Consumed 217ms CPU time, received 1.2K IP traffic, sent 8.7K IP traffic.
апр 13 11:01:07 ___ systemd[1]: Starting Apache HTTPD...
апр 13 11:01:07 ___ systemd[1]: httpd.service: Can't open PID file /run/httpd/httpd.pid (yet?) after start: No such file or directory
апр 13 11:01:07 ___ systemd[1]: Started Apache HTTPD.

```
```
[   10.214917] httpd[676]: segfault at 18 ip 00007fb17c516920 sp 00007ffc0b083ac8 error 4 in libpthread-2.30.so[7fb17c510000+f000]
```
