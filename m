From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: remove local-fs.target, which was accidentially added to systemd 243
Date: Mon, 23 Sep 2019 07:55:47 +0000
Message-ID: <69253.c533995188@nixpkgs.nixlore.dev>
In-Reply-To: <69253@nixpkgs.nixlore.dev>
References: <69253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69253#issuecomment-533995188
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya all. Just to give some context to this patch. It was a result of the Systemd Hackathon that I, @flokli, fpletz, globin and more attended.   First of all, note that it consists of two things. Making sure `local-fs.target` is part of `DefaultDependencies=` again,  and moving to a patchset instead of a fork.  I think we can all agree that number one is desirable, as currently services on master might be started up before the local file system is ready; which is not ideal.

About the second commit:

We had a long discussion with the core maintainers about some bugs we're facing with systemd (e.g. the machinectl stuff, and predictible interfaces names) but we  also went through all our commits that we have one by one and discussed them pretty thoroughly.   They convinced us that many of these patches can either be upstreamed or dropped because there is behaviour in systemd that we didn't know of that can actually implement the semantics we want. 

To give some examples:

* We have a few patches that patch up upstream systemd units, but those can (we think) all be replaced with drop-in units in the NixOS module system. At least, we couldn't find a good reason why that wouldn't be possible.

* We have a patch that makes sure not to get `/nix/store` remounted during boot. However, lennart showed us that we can  add `DefaultDependencies=no` and some other options  to its `nix-store.mount` unit to achieve the same behaviour. 

* The patch that adds `factorypkgconfdir` to the `meson.build` they were not opposed to upstreaming.

* The patch that adds `ROOTPREFIX` the lookup path  can with quite some likelihood be upstreamed.


* Patches that don't enumerate certain directories such as `/usr/lib` they advised us on dropping wherever possible because we missed some places in the codebase anyway where we're still doing the enumeration and in almost all places where this happens the absence of the enumerated directories is not fatal. 


All in all this can drastically decrease the amount of patches that we maintain on top of systemd - probably to the point it is only one or two patches - and will make it a lot easier to follow `systemd-stable` as our base repository. I think this will make life for the maintainer easier.

 Flokli introduced this change because he had to touch the systemd codebase, and this seemed like an easy way to introduce both his desired `local-fs` change, and experiment with having a patchset on top of systemd, and hackathon was limited time so this was the fastest for us to experiment with both goals

Whether we want to do this now,  or whether we want to discuss the patchset part more thoroughly and remove that for now, is both fine to me.

@andir if you're more comfortable with not having the "move to patchset" part in this PR, then I think we should remove it for now and rebase our changes to `nixos/systemd`, as I think getting the `local-fs` change, which currently is important to get `19.09` in a stable shape, is more important than bikeshedding about release processes.  However we should make this decision quickly, as 19.09 is right around the corner and we do need the `local-fs` change in.

P.S.
You remark about "wanting to get removed from the maintainer list" made me feel morally obliged to also add myself to this list so that the systemd package has a bit more bandwidth. Regardless of whether you decide to leave it or not =)  I think others are willing to add themselves to it too. I didn't realise the list was so small.
