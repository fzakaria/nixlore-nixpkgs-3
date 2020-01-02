From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Thu, 02 Jan 2020 23:13:16 +0000
Message-ID: <72074.c570393081@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-570393081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sudo flags were [reverted](https://github.com/NixOS/nixpkgs/pull/76705/commits/ee3f276461414d96830a4a84152b259536478ce3) since spaces in `*Flags` are problematic on master:

```
install flags: SHELL=/nix/store/j78ycszn9vgn0khl0lcpbd087x2mmr66-bash-4.4-p23/bin/bash install_uid=1000 install_gid=100 sudoers_uid=\$\(shell id -u\) sudoers_gid=\$\(shell id -g\) sysconfdir=/nix/store/3w2rk7pf2cbvgpl901z8yjiv6sdqqqay-sudo-1.8.29/etc rundir=\$\(TMPDIR\)/dummy vardir=\$\(TMPDIR\)/dummy DESTDIR=/ install
make: invalid option -- 'u'
make: invalid option -- ')'
make: invalid option -- 'g'
make: invalid option -- ')'
Usage: make [options] [target] ...
```
