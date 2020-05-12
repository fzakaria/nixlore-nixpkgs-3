From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mount points are not created automatically on `nixos-rebuild switch`
Date: Tue, 12 May 2020 11:53:03 +0000
Message-ID: <87291.c627295733@nixpkgs.nixlore.dev>
In-Reply-To: <87291@nixpkgs.nixlore.dev>
References: <87291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87291#issuecomment-627295733
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-fstab-generator` runs automatically on a `systemctl daemon-reload`, and from my understanding of `nixos/modules/system/activation/switch-to-configuration.pl`, L400, we run `systemctl daemon-reload` every time we switch to a new configuration.

`systemctl list-units --all` should list the new `mnt-taos-new.mount` unit.

It wasn't listed without the `--all` option, as the unit wasn't active or failed in the past (from systemctl(1)`:

           List units that systemd currently has in memory. This includes units that are either
           referenced directly or through a dependency, units that are pinned by applications
           programmatically, or units that were active in the past and have failed. By default only units
           which are active, have pending jobs, or have failed are shown; this can be changed with option
           --all.

If you can confirm this, we should indeed update `nixos/doc/manual/configuration/file-systems.xml` to recommend users they'd need to start the `.mount` units instead of invoking the `mount` binaries if they don't have "auto"  (or [x-systemd.automount](https://www.freedesktop.org/software/systemd/man/systemd.automount.html)) options. I assume this is not only the case on a switch, but also after a reboot (but would need checking).

Could you open a PR for this?
