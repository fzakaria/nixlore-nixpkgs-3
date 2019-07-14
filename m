From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf service: init
Date: Sun, 14 Jul 2019 00:29:42 +0000
Message-ID: <62955.c511163402@nixpkgs.nixlore.dev>
In-Reply-To: <62955@nixpkgs.nixlore.dev>
References: <62955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62955#issuecomment-511163402
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the case of host resolv.conf was funny because usually when I've been trying to replace activation scripts, the problem has been how to get a systemd unit to run not just at boot, but also on switch-to-configuration. So in this case, where we actually want it to only run at boot, I think that's the easy case. :grin: But it isn't important right now.

From reading the manual pages, it looks like systemd-resolved has a number of different modes for how it treats resolv.conf, but I don't think any of them have special treatment for a host-provided copy. Either `/etc/resolv.conf` is a symlink to one of resolved's three different available versions... or it isn't, and resolved doesn't write to it, assuming that something else is managing it. Which I guess is fine for the host-provided case, if nothing else writes to it either, and everything on the system knows to use resolved's dbus API or something instead of paying attention to the traditional file? This is hard for me to reason about...

Because it is hard for me to reason about, I still lean toward not renaming that option in this patch. But I'm not going to push, especially since I have no say in whether this PR gets merged. :grin:

As far as I can tell, nixos/modules/system/boot/resolved.nix no longer needs to have a `mkMerge` added, right? I think that's an artifact of a previous version of the patch, and removing it will make the diff smaller.

Aside from those two quibbles, I think this is a good patch and I'd be in favor of somebody merging it.
