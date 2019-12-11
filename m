From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service fails to start #2
Date: Wed, 11 Dec 2019 20:37:49 +0000
Message-ID: <74736.c564722300@nixpkgs.nixlore.dev>
In-Reply-To: <74736@nixpkgs.nixlore.dev>
References: <74736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74736#issuecomment-564722300
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking so long, and thanks for the tips. This is the output of `journalctl -b -u display-manager`:

```
-- Logs begin at Mon 2017-10-23 19:08:02 -02, end at Wed 2019-12-11 17:25:10 -03. --
Dec 11 17:24:40 nixos systemd[1]: Starting X11 Server...
Dec 11 17:24:40 nixos systemd[1]: Started X11 Server.
Dec 11 17:24:40 nixos systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Dec 11 17:24:40 nixos systemd[1]: display-manager.service: Failed with result 'exit-code'.
Dec 11 17:24:40 nixos systemd[1]: display-manager.service: Service RestartSec=200ms expired, scheduling restart.
Dec 11 17:24:40 nixos systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 1.
Dec 11 17:24:40 nixos systemd[1]: Stopped X11 Server.
Dec 11 17:24:40 nixos systemd[1]: Starting X11 Server...
Dec 11 17:24:40 nixos systemd[1]: Started X11 Server.
Dec 11 17:24:40 nixos systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Dec 11 17:24:40 nixos systemd[1]: display-manager.service: Failed with result 'exit-code'.
Dec 11 17:24:41 nixos systemd[1]: display-manager.service: Service RestartSec=200ms expired, scheduling restart.
Dec 11 17:24:41 nixos systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 2.
Dec 11 17:24:41 nixos systemd[1]: Stopped X11 Server.
Dec 11 17:24:41 nixos systemd[1]: Starting X11 Server...
Dec 11 17:24:41 nixos systemd[1]: Started X11 Server.
Dec 11 17:24:41 nixos systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Dec 11 17:24:41 nixos systemd[1]: display-manager.service: Failed with result 'exit-code'.
Dec 11 17:24:41 nixos systemd[1]: display-manager.service: Service RestartSec=200ms expired, scheduling restart.
Dec 11 17:24:41 nixos systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 3.
Dec 11 17:24:41 nixos systemd[1]: Stopped X11 Server.
Dec 11 17:24:41 nixos systemd[1]: display-manager.service: Start request repeated too quickly.
Dec 11 17:24:41 nixos systemd[1]: display-manager.service: Failed with result 'exit-code'.
Dec 11 17:24:41 nixos systemd[1]: Failed to start X11 Server.
```

I tried enabling gdm too, but it also failed, although in a different way:
`journalctl -b -u display-manager`
```
-- Logs begin at Mon 2017-10-23 19:08:02 -02, end at Wed 2019-12-11 17:31:31 -03. --
Dec 11 17:30:46 nixos systemd[1]: Starting X11 Server...
Dec 11 17:30:46 nixos systemd[1]: Started X11 Server.
Dec 11 17:30:46 nixos gdm[856]: Child process -872 was already dead.
Dec 11 17:31:17 nixos gdm[856]: Child process -1215 was already dead.
Dec 11 17:31:21 nixos gdm[856]: Child process -1223 was already dead.
```
