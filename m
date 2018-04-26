From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crontab not able to read a user crontab from a file
Date: Thu, 26 Apr 2018 09:00:43 +0000
Message-ID: <7730.c384566984@nixpkgs.nixlore.dev>
In-Reply-To: <7730@nixpkgs.nixlore.dev>
References: <7730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7730#issuecomment-384566984
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra crontab does not seem to work even when using the `-u` option as root (fails to find the `vi` executable). Maybe this is a low hanging fruit that would help some users?

```shell
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.35, NixOS, 18.03.132083.06c576b0525 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.132083.06c576b0525"`
 - channels(myuser): `"unstable-18.09pre137816.255a833e841"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

$ nix-channel --list
unstable https://nixos.org/channels/nixpkgs-unstable

$ whoami
myuser

$ nix-env -iA unstable.cron

$ sudo crontab -u myuser -e
/var/cron: No such file or directory
/var/cron: created
tabs: No such file or directory
tabs: created
no crontab for myuser - using an empty one
/bin/sh: /usr/bin/vi: No such file or directory
crontab: "/usr/bin/vi" exited with status 127
```
