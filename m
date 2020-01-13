From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/activation: add fisrt-start activation script support
Date: Mon, 13 Jan 2020 11:42:43 +0000
Message-ID: <77607.c573624291@nixpkgs.nixlore.dev>
In-Reply-To: <77607@nixpkgs.nixlore.dev>
References: <77607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77607#issuecomment-573624291
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can put your startup script in a systemd unit: from `man systemd.unit`:
```
           ConditionFirstBoot= takes a boolean argument. This condition may be used to
           conditionalize units on whether the system is booting up with an unpopulated /etc
           directory (specifically: an /etc with no /etc/machine-id). This may be used to
           populate /etc on the first boot after factory reset, or when a new system
           instance boots up for the first time.
```
