From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it still worth splitting up gcc/gfortran/etc. into completely separate derivations?
Date: Sat, 08 Apr 2017 13:20:04 +0000
Message-ID: <24708.c292717674@nixpkgs.nixlore.dev>
In-Reply-To: <24708@nixpkgs.nixlore.dev>
References: <24708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24708#issuecomment-292717674
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@butterflya a couple of points:

1. Agree that this bug isn't particularly actionable. We (or I at least, and I've seen others do it too) often use the bug tracker for questions and community discussion (note the existence of the "community feedback" label that I applied here), and this was intended along those lines. It's not particularly pleasing to purists, but I'm happy to close this once we've resolve that it's either infeasible to merge the derivations or we've actually done it
2. Preaching at (comparatively) long-time Nix users about what Nix is and is not won't get you many brownie points. I've spent the past couple of years of my life doing my best to advance the state of what Nix is, so you giving me a point-in-time summary of what it is doesn't really sway me much. I understand perfectly well that Nix is bad at incremental recompilation within projects (I've probably recompiled LLVM+clang from scratch more times than many LLVM developers have because of this) and I'm saying in this ticket that there's probably an opportunity to reduce that, without revamping the entire Nix model. I don't want to remove `gcc` or figure out if it's here to stay or anything particularly world-shaking. I'm just saying that the community at large (and Hydra) is probably rebuilding a ton of stuff unnecessarily that could be fairly trivially shared between those derivations without deeply changing the expression or the underlying compilation model. That's it.

Edit: sorry, rereading this, it sounds unfriendlier than I meant. I'm just not sure, concretely (short of questioning whether gcc is a good long-term investment or changing the underlying Nix build model) what you think I should be doing differently here. If you think it's a question better posed to the mailing list, I could buy that, but I find that the issue tracker tends to get more eyeballs, and allows me to highlight people and ties in better with the repository.
