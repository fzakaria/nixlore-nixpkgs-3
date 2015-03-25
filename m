From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Wed, 25 Mar 2015 18:05:21 +0000
Message-ID: <6662.c86152047@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-86152047
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, `restartIfChanged = false` still doesn't help:

``` bash
$ systemctl cat fetch-ec2-data.service | grep RestartIfChanged
X-RestartIfChanged=false
```

``` bash
$ journalctl -u fetch-ec2-data.service | tail -n3
systemd[1]: Stopping Fetch EC2 Data...
fetch-ec2-data-start[1617]: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/installer/tools/nixos-rebuild.sh: line 1: 11484 Terminated              $pathToConfig/bin/switch-to-configuration "$action"
systemd[1]: Stopped Fetch EC2 Data.
```

:frowning:
