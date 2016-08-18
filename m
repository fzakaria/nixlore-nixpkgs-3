From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: add mechanism which lustrates all impurities from /
Date: Thu, 18 Aug 2016 21:36:46 +0000
Message-ID: <17784.c240864896@nixpkgs.nixlore.dev>
In-Reply-To: <17784@nixpkgs.nixlore.dev>
References: <17784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17784#issuecomment-240864896
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ibrahimsag If you want to avoid the password prompt, just invoke the script non-interactively (e.g., `ssh targethost 'curl https://script/url | bash'`). I think nixos-install checks to see if a terminal is allocated before prompting for the password (otherwise silently skips setting one), so I supposed you could look at the source and find another way to hack around the prompt's condition of appearance, but I just prefer the remote invocation anyway. Remember to have a way to login provided in configuration.nix somewhere.

nixos-install does try to rebuild on occasion, usually when a single fetch fails and it thinks the .nar.xz is unavailable for that package. The quickest solution is to cancel the whole installation and restart. The long term solution would be to find a way to get it to retry a certain number of times, by use or addition of command line options, before falling back to building from source, if at all.

If by "insufficient resources" you mean running out of RAM, then creating and activating swapfiles is the solution. nixos-infect does this, but it only adds 2047M because of some really weird bug in the 32bit version. On 64bit you can increase this swapspace to anything the disk will accommodate.

@obadz If this change is accepted into nixpkgs, send me a PR for nixos-infect and I will merge your  changes there too. Using initrd to do the filesystem replacement is better than my kludgy rsync method. Thanks for investing the time to figure out how to do so. I don't use nixos-infect daily, so I haven't had a pressing need to develop it any further, but I appreciate the need for it to be more robust than it currently is.

The cleanest solution is still @aszlig 's original idea, to reboot into an initrd that resizes/repartitions the disk and installs nixos in a way that's easily revertible (or dual-bootable). That's considerably more involved, since it requires a reliable in-place repartitioner, but it seems like we're already on that path anyway.
