From: "gagliani" <gagliani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
Date: Fri, 07 Aug 2020 17:28:48 +0000
Message-ID: <44307.c670626210@nixpkgs.nixlore.dev>
In-Reply-To: <44307@nixpkgs.nixlore.dev>
References: <44307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44307#issuecomment-670626210
X-GitHub-Login: gagliani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed in teamviewerd.service   /var/run/teamviewerd.pid --> /run/teamviewerd.pid

[Unit]
Description = TeamViewer remote control daemon
After = network.target network-online.target dbus.service
Wants = network-online.target
Requires = dbus.service

[Service]
Type = forking
PIDFile = /run/teamviewerd.pid
ExecStart = /opt/teamviewer/tv_bin/teamviewerd -d
Restart = on-abort
StartLimitInterval = 60
StartLimitBurst = 10

[Install]
WantedBy = multi-user.target

[root@localhost ~]# systemctl start teamviewerd.service
[root@localhost ~]# systemctl status teamviewerd.service
● teamviewerd.service - TeamViewer remote control daemon
   Loaded: loaded (/etc/systemd/system/teamviewerd.service; enabled; vendor preset: disabled)
   Active: active (running) since Sex 2020-08-07 14:21:39 -03; 3s ago
  Process: 6442 ExecStart=/opt/teamviewer/tv_bin/teamviewerd -d (code=exited, status=0/SUCCESS)
 Main PID: 6444 (teamviewerd)
    Tasks: 16
   Memory: 5.9M
   CGroup: /system.slice/teamviewerd.service
           └─6444 /opt/teamviewer/tv_bin/teamviewerd -d

Ago 07 14:21:38 localhost.localdomain systemd[1]: Starting TeamViewer remote control daemon...
Ago 07 14:21:39 localhost.localdomain systemd[1]: Started TeamViewer remote control daemon.
[root@localhost ~]#
