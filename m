From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mysql inconsistent dataDir setting
Date: Sat, 20 May 2017 10:57:13 +0000
Message-ID: <17998.c302866036@nixpkgs.nixlore.dev>
In-Reply-To: <17998@nixpkgs.nixlore.dev>
References: <17998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17998#issuecomment-302866036
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO the most safe and correct thing for us to do is:

1. On new systems (>= 17.09) use MySQL's default (/var/lib/mysql) datadir
2. On older systems, do nothing and leave the datadir in the same place it is using `stateVersion`

I feel:

1. trying to move it is dangerous and seriously playing with fire, think roll-backs and roll-forwards. Think datasets in the hundreds of gigabytes. Think other, out-of-band automation. Think systemd services with special access grants. Think apparmor profiles.

2. Making it match mongodb / postgresql is a foolish consistency, and moving to match upstream is a better choice. This helps new users fix problems with MySQL, old users find the data dir faster, and matches upstream expectations.
