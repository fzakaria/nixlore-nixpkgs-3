From: "xenoscopic" <xenoscopic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutagen doesn't install mutagen agents
Date: Thu, 27 Feb 2020 23:43:53 +0000
Message-ID: <81219.c592234324@nixpkgs.nixlore.dev>
In-Reply-To: <81219@nixpkgs.nixlore.dev>
References: <81219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81219#issuecomment-592234324
X-GitHub-Login: xenoscopic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, author of Mutagen here, super excited to see a Nix package for it!

I just thought I'd mention that the `mutagen-agents.tar.gz` bundle currently needs to be placed in the same directory as the `mutagen` executable itself.  This is something I've been meaning to improve for a while now (by allowing it to be put in a `libexec` directory), but I haven't had a chance to implement it yet, mostly because it's a little tricky to get right with package managers like Homebrew that symlink binaries into a different target location.

I'm not very familiar with Nix, but I'm sure that it would prefer to avoid having this tarball in the `bin` directory.  So I'm happy to push ahead on trying to support the `libexec`-based layout if that's helpful here (or perhaps something more general if NixOS prefers a different layout).
