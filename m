From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshd does not start when listenAddresses is set to an bridge interface
Date: Fri, 31 Oct 2014 10:27:25 +0000
Message-ID: <4748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4748
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This applies only at boot because sshd is startet before the bridge interfaces are ready.

```
sshd[1822]: error: Bind to port 64022 on 1.1.1.1 failed: Cannot assign requested address.
sshd[1822]: error: Bind to port 22 on 192.168.77.222 failed: Cannot assign requested address.
sshd[1822]: fatal: Cannot bind any address.
systemd[1]: sshd.service never wrote its PID file. Failing.
systemd[1]: Failed to start SSH Daemon.
systemd[1]: Unit sshd.service entered failed state.
systemd[1]: Started X11 Server.
kernel: Bridge firewalling registered
systemd[1]: Found device /sys/subsystem/net/devices/br1.
systemd[1]: Starting Configuration of br1...
kernel: device eth0 entered promiscuous mode
kernel: device eth1 entered promiscuous mode
systemd[1]: Found device /sys/subsystem/net/devices/br0.
systemd[1]: Starting Configuration of br0...
br1-cfg-start[1847]: bringing up interface...
br0-cfg-start[1848]: bringing up interface...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4748
