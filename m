From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-nspawn does not work with debootstrap created systems
Date: Fri, 11 Nov 2016 19:13:01 +0000
Message-ID: <20116.c260032464@nixpkgs.nixlore.dev>
In-Reply-To: <20116@nixpkgs.nixlore.dev>
References: <20116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20116#issuecomment-260032464
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here are my commands how to reproduce this

```
% nix-env -iA nixos.debootstrap
installing ‘debootstrap-1.0.80’
...
% debootstrap --arch=amd64 stable ./DebianJessie
...
% sudo systemd-nspawn -b -D ./DebianJessie                                                                                        ⏎
Spawning container DebianJessie on /home/rok/./DebianJessie.
Press ^] three times within 1s to kill container.
/etc/localtime does not point into /usr/share/zoneinfo/, not updating container timezone.
Cannot be run in a chroot() environment.
```

then execution freezes. i guess i'm more posting this as a self reference so that i can debug this once i find time.
