From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS umount errors during shutdown
Date: Mon, 05 Feb 2018 10:53:29 +0000
Message-ID: <34616.c363049729@nixpkgs.nixlore.dev>
In-Reply-To: <34616@nixpkgs.nixlore.dev>
References: <34616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34616#issuecomment-363049729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you use `legacy` mountpoints as described in the wiki: https://nixos.wiki/wiki/NixOS_on_ZFS#How_to_use_it (`zfs set mountpoint=legacy filesystem)`?
Otherwise mountpoints cannot be correctly ordered on startup and shutdown. 
This might change in future, when we have a fstab generator for zfs: https://github.com/zfsonlinux/zfs/pull/4943
