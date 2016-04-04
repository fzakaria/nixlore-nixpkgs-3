From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: running tinc via systemd does not seem to able to use dns
Date: Mon, 04 Apr 2016 01:03:33 +0000
Message-ID: <14433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14433
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Before I upgraded to 16.03 I had a tinc use dns to find the vpn host it connects to.  Since upgrading to 16.03 it no longer seems to be able to use dns.  if I change the dns name to a static ip my problem of connecting to the vpn goes away.
### Steps to reproduce

Setup a tinc environment using hostnames and not static ips
## Technical details

16.03.498.f8a5d1e (Emu)
nix-env (Nix) 1.11.2
"16.03.498.f8a5d1e"

journalctl output
```
Apr 03 20:59:03 toadman polkitd[1076]: Registered Authentication Agent for unix-process:26530:3445431 (system bus name :1.78 [/run/current-system/sw/bin/pkttyagent --notify-fd 4 --fallback], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
Apr 03 20:59:03 toadman systemd[1]: Starting Tinc Daemon - mavericks...
Apr 03 20:59:03 toadman systemd[1]: Started Tinc Daemon - mavericks.
Apr 03 20:59:03 toadman audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=tinc.mavericks comm="systemd" exe="/nix/store/m04qal8fw9pchqj4h5q9m54hvqh4grrd-systemd-229/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 03 20:59:03 toadman kernel: audit: type=1130 audit(1459731543.792:167): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=tinc.mavericks comm="systemd" exe="/nix/store/m04qal8fw9pchqj4h5q9m54hvqh4grrd-systemd-229/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 03 20:59:03 toadman tinc.mavericks-start[26541]: tincd 1.1pre-2016-01-28-d8ca00f (Jan  1 1970 00:00:01) starting, debug level 0
Apr 03 20:59:03 toadman tinc.mavericks-start[26541]: /dev/net/tun is a Linux tun/tap device (tun mode)
Apr 03 20:59:03 toadman polkitd[1076]: Unregistered Authentication Agent for unix-process:26530:3445431 (system bus name :1.78, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8) (disconnected from bus)
Apr 03 20:59:03 toadman NetworkManager[979]: <warn>  (tinc.mavericks): arping could not be found; no ARPs will be sent
Apr 03 20:59:03 toadman tinc.mavericks-start[26541]: Ready
Apr 03 20:59:03 toadman tinc.mavericks-start[26541]: Error looking up MYHOST.com port 443: No address associated with hostname
Apr 03 20:59:03 toadman dbus[915]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service'
Apr 03 20:59:03 toadman systemd[1]: Starting Network Manager Script Dispatcher Service...
Apr 03 20:59:03 toadman dbus[915]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Apr 03 20:59:03 toadman audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=NetworkManager-dispatcher comm="systemd" exe="/nix/store/m04qal8fw9pchqj4h5q9m54hvqh4grrd-systemd-229/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 03 20:59:03 toadman kernel: audit: type=1130 audit(1459731543.861:168): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=NetworkManager-dispatcher comm="systemd" exe="/nix/store/m04qal8fw9pchqj4h5q9m54hvqh4grrd-systemd-229/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 03 20:59:03 toadman systemd[1]: Started Network Manager Script Dispatcher Service.
Apr 03 20:59:03 toadman nm-dispatcher[26553]: Dispatching action 'up' for tinc.mavericks
Apr 03 20:59:03 toadman systemd[1]: Reached target Services Requiring IP Connectivity.
Apr 03 20:59:03 toadman systemd[1]: Reached target Network is Online.
Apr 03 20:59:05 toadman ntpd[807]: Listen normally on 12 tinc.mavericks 172.16.50.42:123
Apr 03 20:59:05 toadman ntpd[807]: new interface(s) found: waking up resolver
Apr 03 20:59:06 toadman NetworkManager[979]: <warn>  (tinc.mavericks): arping could not be found; no ARPs will be sent
Apr 03 20:59:08 toadman tinc.mavericks-start[26541]: Error looking up MYHOST.com port 443: No address associated with hostname
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14433
