From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs raid rootfs timing problem leads to mount fail
Date: Fri, 29 Nov 2019 11:24:54 +0000
Message-ID: <74468.c559759353@nixpkgs.nixlore.dev>
In-Reply-To: <74468@nixpkgs.nixlore.dev>
References: <74468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74468#issuecomment-559759353
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I also knew about this workaround from IRC, but this obviously shouldn't happen in the first place. Probably there should be some loop doing "btrfs device scan" and trying to mount with a timeout.
