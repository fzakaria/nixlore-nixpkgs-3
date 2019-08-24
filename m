From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Sat, 24 Aug 2019 06:29:09 +0000
Message-ID: <38535.c524525301@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-524525301
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think they're better used as example values rather than presets.

And I respectfully disagree. Sure, there is a trade-off there. But, IMHO, most users not needing to configure anything to get a reasonable zsh config by default wins over most users needing to manually override a bunch of `configuration.nix` options with their example values so that a couple users with heavily modified `~/.zshrc`s would be spared from adding a single line into their `~/.zshenv`.

> I've been switching to home-manager for personal dotfiles management, and this took quite a bit of digging to find where my theme was being mangled.  It's very non-obvious that NixOS is setting the prompt to something other than the ZSH default.

> require debugging

Well, like I said, I find the whole premise of this rather weird. Like, it explicitly sets the prompt to something non-default in the /etc/zshrc. That file is also rather short. I find it strange that somebody needs to do "debugging" to find that line there.

Moreover, half of the stuff I wrote in this thread can be found by running `man zsh` and pressing the "End" button to read the last sections about startup files (having such a section at the very end of the manual is a very standard thing, applicable to most UNIX programs, now knowing about this is rather strange, IMHO), other half can be found by running `info zsh` and searching for "promptinit" (or just running `info zsh "prompt themes"`) (searching `info X` for program "X" for its builtin commands/keywords is another of those the most basic UNIX skills, IMHO) (yes, `info` is absolutely awesome and you absolutely should learn to use it well, e.g. a couple more awesome examples: `info bash '$!'`, `info gdb disassemble`; yes, it's much more efficient than searching the web, and it does not spy on you doing it).

But I made #67376. It won't hurt, I guess.
