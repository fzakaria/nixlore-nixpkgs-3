From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Enable trim by default
Date: Sat, 28 Sep 2019 06:38:02 +0000
Message-ID: <69672.c536159279@nixpkgs.nixlore.dev>
In-Reply-To: <69672@nixpkgs.nixlore.dev>
References: <69672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69672#issuecomment-536159279
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel a bit uneasy enabling this by default since it incurs a performance impact which is unnecessary for spinning disks. According to the related ZFS PR #8419, it will only do trim if the underlying block device supports discard though. If that works as intended :+1: from me. I wonder why ZoL disabled it by default then.

Regarding `services.fstrim`, how does this interact with ZFS since it has its own trimming feature? And how do other filesystems on spinning disks behave if you do a trim?
