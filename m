From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Wed, 02 Jul 2014 11:09:58 +0000
Message-ID: <3125.c47763401@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47763401
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman yes. I followed your instructions on the wiki except the boot RAID.

The error I reported happens during bootup, its very easy to miss, as in the system continues to function.

It seems the whole zfs-mount systemd service is unreliable. 

At least I can disable it, which prevents the error from coming up, and the ZFS filesystems are still mounted.

Can you look into the the purpose of zfs-mount service is for, and if it conflicts with the legacy + fstab nix boot phases?

As @Shados said, it's failing cause the filesystem is **already** mounted prior to the service running.
