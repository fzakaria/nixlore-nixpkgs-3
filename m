From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: make systemd-nspawn work out of the box on a NixOS root filesystem
Date: Wed, 23 Jan 2019 20:49:27 +0000
Message-ID: <35364.c456960621@nixpkgs.nixlore.dev>
In-Reply-To: <35364@nixpkgs.nixlore.dev>
References: <35364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35364#issuecomment-456960621
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With my patch applied on top of this, I get following for containers:
```
# ls -l /var/lib/containers/db2/etc/static
lrwxrwxrwx 1 root root 51 Jan 23 15:29 /var/lib/containers/db2/etc/static -> /nix/store/c7xn0a16907d2mi3kyidina9hg3r9nh4-etc/etc
# ls -l /var/lib/containers/db2/etc/static/os-release
lrwxrwxrwx 1 root root 53 Dec 31  1969 /var/lib/containers/db2/etc/static/os-release -> ../../kxh43f5rrcj3620rl82jsmvxs95g5qwg-etc-os-release
```
Last one looks strange, but actually all good, it is a relative `static/os-release` symlink and resolves against `/nix/store/c7xn0a16907d2mi3kyidina9hg3r9nh4-etc/etc`
