From: "brano543" <brano543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd ignoring special prefixes
Date: Wed, 04 Mar 2020 14:55:17 +0000
Message-ID: <81727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81727
X-GitHub-Login: brano543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have installed systemd 243 from nixpkgs repository and I am having trouble using special executable prefixes in service files. Every time I use prefix + or !, the respective line gets ignored.

**To Reproduce**
Modified /usr/lib/systemd/system/sshd.service
```
[Unit]
Description=OpenSSH server daemon
Documentation=man:sshd(8) man:sshd_config(5)
After=network.target sshd-keygen.service
Wants=sshd-keygen.service

[Service]
Type=notify
EnvironmentFile=/etc/sysconfig/sshd
ExecStartPre=!/bin/echo 'test'
ExecStart=/usr/sbin/sshd -D $OPTIONS
ExecReload=/bin/kill -HUP $MAINPID
KillMode=process
Restart=on-failure
RestartSec=42s

[Install]
WantedBy=multi-user.target
```
the output doesn't contain the echo.
```
sshd.service - OpenSSH server daemon
   Loaded: loaded (/usr/lib/systemd/system/sshd.service; enabled; vendor preset: enabled)
   Active: active (running) since Wed 2020-03-04 15:53:57 CET; 4s ago
     Docs: man:sshd(8)
           man:sshd_config(5)
 Main PID: 24336 (sshd)
    Tasks: 1
   CGroup: /system.slice/sshd.service
           └─24336 /usr/sbin/sshd -D

Mar 04 15:53:57 pandora systemd[1]: Starting OpenSSH server daemon...
Mar 04 15:53:57 pandora sshd[24336]: Server listening on 0.0.0.0 port 22.
Mar 04 15:53:57 pandora sshd[24336]: Server listening on :: port 22.
Mar 04 15:53:57 pandora systemd[1]: Started OpenSSH server daemon.
```

**Expected behavior**
Output of systemctl status sshd should be following.
```
sshd.service - OpenSSH server daemon
   Loaded: loaded (/usr/lib/systemd/system/sshd.service; enabled; vendor preset: enabled)
   Active: active (running) since Wed 2020-03-04 15:43:23 CET; 6s ago
     Docs: man:sshd(8)
           man:sshd_config(5)
  Process: 23168 ExecStartPre=/bin/echo test (code=exited, status=0/SUCCESS)
 Main PID: 23170 (sshd)
    Tasks: 1
   CGroup: /system.slice/sshd.service
           └─23170 /usr/sbin/sshd -D

Mar 04 15:43:23 pandora systemd[1]: Starting OpenSSH server daemon...
Mar 04 15:43:23 pandora echo[23168]: test
Mar 04 15:43:23 pandora sshd[23170]: Server listening on 0.0.0.0 port 22.
Mar 04 15:43:23 pandora sshd[23170]: Server listening on :: port 22.
Mar 04 15:43:23 pandora systemd[1]: Started OpenSSH server daemon.

```

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81727
