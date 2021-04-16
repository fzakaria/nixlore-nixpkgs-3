From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Fri, 16 Apr 2021 12:33:17 +0000
Message-ID: <50455.c821142090@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-821142090
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!
```
root@hetzner-AX41-UEFI-ZFS-NVME:~]# systemctl --user list-units ssh-agent.service --all
  UNIT              LOAD   ACTIVE   SUB  DESCRIPTION
  ssh-agent.service loaded inactive dead SSH Agent

LOAD   = Reflects whether the unit definition was properly loaded.
ACTIVE = The high-level unit activation state, i.e. generalization of SUB.
SUB    = The low-level unit activation state, values depend on unit type.
1 loaded units listed.
To show all installed unit files use 'systemctl list-unit-files'.
```
It shows as dead, but the command `journalctl _SYSTEMD_UNIT=ssh-agent.service` doesn't show anything in the logs.
Not  sure how to debug further.
