From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaceFM's su, sudo and sudo
Date: Sat, 28 May 2016 12:17:42 +0000
Message-ID: <15758.c222305667@nixpkgs.nixlore.dev>
In-Reply-To: <15758@nixpkgs.nixlore.dev>
References: <15758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15758#issuecomment-222305667
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall agree with OP.

`gksu` would become a runtime dependency of spacefm even with `echo 'graphical_su=${pkgs.gksu}/bin/gksu >> $out/etc/spacefm/spacefm.conf'` though, but that would still be fine.

`--with-preferable-sudo=${pkgs.sudo}/bin/sudo` is utterly useless either way since sudo is only `setuid root` in `/var/setuid-wrappers/sudo`

Would also be fine to set `--sysconfdir=/etc` and configure the file from a nixos module.
