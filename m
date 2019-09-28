From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Enable trim by default
Date: Sat, 28 Sep 2019 08:53:26 +0000
Message-ID: <69672.c536167524@nixpkgs.nixlore.dev>
In-Reply-To: <69672@nixpkgs.nixlore.dev>
References: <69672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69672#issuecomment-536167524
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.fstrim` is orthogonal to zfs, it's just for the same thing for other filesystems (I think ubuntu also has such a timer-activated service running). Also note that services.zfs.trim.enable is a systemd-timer-based weekly trim that is different from the `autotrim` property that is builtin into zfs.
From the `zfs` manpage:

> Be aware that automatic trimming of recently freed data blocks can put significant stress on the underlying storage devices. This will vary depending of how well the specific device handles these commands. For lower end devices it is often possible to achieve most of the benefits of automatic trimming by running an on-demand (manual) TRIM periodically using the zpool trim command.

which is probably why zfsonlinux does not enable `autotrim` by default.
