From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Thu, 14 Jun 2018 16:01:39 +0000
Message-ID: <39225.c397348001@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-397348001
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't get far with debugging this, see ZFS bug above. However, here is recipe for reproducing this in QEMU:

1. Patch https://pastebin.com/NxaL1mta into your nixpkgs, adjusting /home/clemens/devel/{spl,zfs} paths for checked out hackable versions of spl-0.7-release and zfs-0.7-release git branches.
2. Run "nix-build -A stable zfs.nix" under nixos/tests

My next attempt is changing the kernel source in the test above to a local git checkout, so that I can run git bisect between v4.15 and v4.16.
