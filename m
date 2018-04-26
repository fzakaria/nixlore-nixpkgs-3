From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Thu, 26 Apr 2018 20:25:11 +0000
Message-ID: <39225.c384777606@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-384777606
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem Origin: https://github.com/zfsonlinux/zfs/pull/7287
Problem Fix: https://github.com/tonyhutter/zfs/commit/d565bdaaf3a045c753aebb85d19424d01c861932

It looks like instead of loading the zfs module - the strategy is now to load zfs automatically when /dev/zfs is accessed (which itself is created by systemd-tmpfiles.) Sadly - this doesn't work in Dracut since systemd-tmpfiles isn't loaded at that point.

From the fix above - it looks like we just need to `modprobe zfs` before `udevadm settle` runs.

I'm not sure how NixOs handles initrd though so this may not be relevant.
