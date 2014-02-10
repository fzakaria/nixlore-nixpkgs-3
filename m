From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Mon, 10 Feb 2014 23:28:06 +0000
Message-ID: <247.c34704150@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-34704150
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this issue seems to be pushing up through my TODO fast this month, after being there for a year at least :-) I think nixos isn't enough, as we want user envs as well. Various re-generating could be plugged into my planned scheme, but beware of using these system/profile-wide paths -- e.g. because of gstreamer and gio modules on them I have crashes (not matching versions and bad/no check on loading them).

Also, if we find a good way of auto-detecting similar run-time dependencies, it would be nice to have some advanced analogy of `autoreconfHook`, which would auto-wrap the affected executables some time around fixupPhase.
