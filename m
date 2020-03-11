From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Wed, 11 Mar 2020 20:40:53 +0000
Message-ID: <82310.c597868123@nixpkgs.nixlore.dev>
In-Reply-To: <82310@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#issuecomment-597868123
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should probably be backported to 20.03, given we don't default to networkd, meaning .link file handling is broken there.
> 
> yes and no. The link files that ship with systemd are still being read by udev afaik; And I'm not sure how wide-spread link files for non networkd setups are currently as they were broken before anyway...

Yes, the systemd-provided files are read, but if people want to change some behaviour, try to apply the changes in `.link` files posted on the internet, it just doesn't work at all - and then you might come up with hacks like in https://github.com/NixOS/nixpkgs/pull/77405, or just give up.

I don't think fixing this for 20.03 will cause harm, so don't see a problem with backporting this fix into the (not-yet-released) 20.03 branch.
