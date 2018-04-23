From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: wait for udev to settle before starting networkd
Date: Mon, 23 Apr 2018 09:30:16 +0000
Message-ID: <39340.c383513430@nixpkgs.nixlore.dev>
In-Reply-To: <39340@nixpkgs.nixlore.dev>
References: <39340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39340#issuecomment-383513430
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream systemd-networkd now renames network interfaces itself, which seems like a good idea, no?

 it's still `udev`, not `networkd`. The `.link` files control the `net_setup_link` builtin of `udev`, see `systemd.link(5)`. 

> That would prevent race conditions, 

Unfortunately no. The race condition occurs because nixos brings up interfaces in stage 1 _without_ renaming them, we only add the renaming rule in `stage 2`. `networkd` just tries to configure all interfaces that it finds, hence a race condition with `udev` trying to rename them in stage 2. 

The best solution is to do renaming when the interfaces are first created in stage 1, see #39329. 
 
> but require us to have different udev rules, when networkd is enabled vs. disabled.

Actually, no if we do the renaming in stage 1.

>Back then I made the mistake merging/reverting both features independently. However the combination of both should make renaming interfaces to work properly

Thanks for the references, I had not seen your previous PRs. Yes, switching back to upstream rules and `.link` files is a good idea, we should integrate this into #39329.  

There's a small drawback: the builtin mechanism is controlled by the `net.ifnames` kernel boot parameter, so changing `predictableInterfaceNames` will require a reboot. I  don't mind at all but there was a discussion about this a long time ago, f7563698dfcc4621cc996142b046c6a4941e68ec and  1def5bad35b45a56d0e21f5c8304df416fbdd7cf.
