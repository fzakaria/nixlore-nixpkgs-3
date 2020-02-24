From: "ertw" <ertw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd.service fails during 19.03 -> 19.09 upgrade
Date: Mon, 24 Feb 2020 16:28:45 +0000
Message-ID: <69258.c590418255@nixpkgs.nixlore.dev>
In-Reply-To: <69258@nixpkgs.nixlore.dev>
References: <69258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69258#issuecomment-590418255
X-GitHub-Login: ertw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I ran into this issue moving a machine from 19.03 -> 19.09, and had to delete `/var/lib/systemd/timesync` per [what I found on the Arch wiki](https://wiki.archlinux.org/index.php/Systemd-timesyncd#systemd-timesyncd_fails_to_start_after_systemd_242.0-1_update), so I guess this is a larger issue affecting systemd 243. After deleting that file, the upgrade worked fine :heavy_check_mark: 

The error I was seeing on attempting `nixos-rebuild switch --upgrade` was: `-timesyncd (code=exited, status=238/STATE_DIRECTORY)`
