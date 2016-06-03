From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: init at 2.0.0.4146 + sonarr service
Date: Fri, 03 Jun 2016 16:27:43 +0000
Message-ID: <15957.c223626530@nixpkgs.nixlore.dev>
In-Reply-To: <15957@nixpkgs.nixlore.dev>
References: <15957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15957#issuecomment-223626530
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the dllconfig only needed for linux (not for example for darwin)?

The service definition differs slightly from [upstream](https://github.com/Sonarr/Sonarr/wiki/Autostart-on-Linux):
```
ExecStart=<path to mono> <path to NzbDrone.exe> -nobrowser
TimeoutStopSec=20
KillMode=process
```
No sure why they pass `-nobrowser` and set `KillMode` ([defaults](https://www.freedesktop.org/software/systemd/man/systemd.kill.html#KillMode=) to `control-group`)
