From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimagekit: init at 20180727
Date: Mon, 06 Aug 2018 19:20:57 +0000
Message-ID: <44520.c410823357@nixpkgs.nixlore.dev>
In-Reply-To: <44520@nixpkgs.nixlore.dev>
References: <44520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44520#issuecomment-410823357
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like wouldn't it be awesome if one could just do nix-build ./default.nix pkgsAppImage.emacs (or whatever else) and distribute the result. With nix-bundle integrated into nixpkgs the answer to the general question of "What is the most simple way to turn my app into AppImage on any distro?" would be "Install nix, package your app for nixpkgs."

I think this is definitely an option in the future. The main issue is how slow startup times are. Even small things take up to a second to start up. But I definitely think we can get the times down if we switch 

> That would work for cross-compilation too almost automagically, which is very hard to do with other tools I'm aware of. And it would also solve the problem of nix installer for non-NixOS not working on distros with different libcs (which was my motivation in making this; it's easy to forget that other things exist when using nix, but I was recently reminded that they do, and my first idea was to just install nix there, but it failed :(

We would have trouble putting the Nix installer in nix-bundle - the chroot will prevent it from working I think. I think the more cross-platform alternative to nix-bundle for these use cases is just to link everything statically.

> so I played with nix-bundle till I hacked something that worked good enough, the whole thing would've been much better if nix was distributed as a self-sufficient bundle).

I actually provide a single executable Nix at https://matthewbauer.us/nix. I use it a lot in places where I don't have sudo. You can build it yourself with this pr: https://github.com/matthewbauer/nix-bundle/pull/35.
