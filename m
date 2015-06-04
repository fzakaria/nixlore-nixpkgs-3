From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Add services file for taskwarrior server service
Date: Thu, 04 Jun 2015 15:24:40 +0000
Message-ID: <7771.c108934448@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771#issuecomment-108934448
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, issue remains:

```
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
warning: not applying UID change of user ‘nscd’
warning: not applying UID change of user ‘ntp’
warning: not applying UID change of user ‘sshd’
warning: the following units failed: taskserver.service

● taskserver.service - taskserver Service.
   Loaded: loaded (/nix/store/klzlwwkjkb6aki8wclbf7zrlaz4nlr31-unit-taskserver.service/taskserver.service)
   Active: failed (Result: exit-code) since Do 2015-06-04 17:23:00 CEST; 31ms ago
  Process: 14274 ExecStartPre=/nix/store/q9dql36l9ny58snw6v0bz92ds9f614iy-unit-script/bin/taskserver-pre-start (code=exited, status=217/USER)

Jun 04 17:23:00 lucy systemd[14274]: Failed at step USER spawning /nix/store/q9dql36l9ny58snw6v0bz92ds9f614iy-unit-script/bin/taskserver-pre-start: No such process
Jun 04 17:23:00 lucy systemd[1]: taskserver.service: control process exited, code=exited status=217
Jun 04 17:23:00 lucy systemd[1]: Failed to start taskserver Service..
Jun 04 17:23:00 lucy systemd[1]: Unit taskserver.service entered failed state.
Jun 04 17:23:00 lucy systemd[1]: taskserver.service failed.
warning: error(s) occured while switching to the new configuration
```
