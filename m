From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimagekit: init at 20180727
Date: Mon, 06 Aug 2018 20:04:34 +0000
Message-ID: <44520.c410835932@nixpkgs.nixlore.dev>
In-Reply-To: <44520@nixpkgs.nixlore.dev>
References: <44520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44520#issuecomment-410835932
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue is how slow startup times are

I think it's good enough already. nix-bundle saved me a couple hours of the usual screwing around trying to properly compile things I need with all the options I want on an impure distro. I'd feel like I'm winning the cost/benefit thing even if it'd had taken a minute to start. (Unless I'd need to start it hundreds of times or something.)

But having an option of caching the unpacked bundle would be nice, I completely agree.

> We would have trouble putting the Nix installer in nix-bundle - the chroot will prevent it from working I think.

Assuming non-root pids can manipulate their own VFS namespace I'd expect we can just point /nix to the /nix in the parent's namespace.

> I think the more cross-platform alternative to nix-bundle for these use cases is just to link everything statically.

That would work for the nix use case, but I made this in the hope that I would eventually be able to make app binaries I could directly use on other distros. Like, I want to take my emacs together with config and packages to other people's machines sometimes to show them how awesome org-mode is.

"Here is the binary you can run in an Ubuntu VM, here's the .nix expression you can build if you don't want to run my binaries, take it, play with it" is much more convincing than "Here, let me show you how it works on my machine in my hands with piles of magic .el and scripts you're not gonna see."

> I actually provide a single executable Nix at https://matthewbauer.us/nix. I use it a lot in places where I don't have sudo. You can build it yourself with this pr: https://github.com/matthewbauer/nix-bundle/pull/35.

Yeah, I saw that. Wouldn't it be nice if nixos.org's nix would be like this too, right? (And screw the old UI :) )
