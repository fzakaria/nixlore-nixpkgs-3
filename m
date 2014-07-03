From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Thu, 03 Jul 2014 10:34:05 +0000
Message-ID: <3125.c47890884@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47890884
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read in other places md127 is the default when it cannot detect the metadisk. Mostly because of the mdadm.conf file not existing. I think there's supposed to be a config file persisted in `/mnt/etc/mdadm.conf`. There's an issue like this on the Ubuntu forums.

I put it in the hardware-configuration.nix. In fact NixOS detects it when I run `nixos-generate-config`.

Here's the discussion:

http://askubuntu.com/a/209750/234244

How does NixOS assemble the RAID upon boot?

I would put up a new issue, but I don't really know what exactly the problem is.

Now I'm experimenting with parted + GPT instead of sgdisk. Hopefully it gives me better results!
