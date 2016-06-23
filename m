From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Thu, 23 Jun 2016 09:15:57 +0000
Message-ID: <16356.c227993975@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-227993975
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [...] and the --login part would be optional and configurable with some boolean.
> 
> what is exactly the impact of this option and how would users configure environment variables?

@rvl, @DamienCassou, true, it might be a power-user case… but I dunno.

I’m using my dotfiles on several different systems (non-NixOS, but I like NixOS the most, obviously :heart_eyes_cat:). It is a common practice to set your “login” env vars (i.e. ones that _every_ application you’re running as your user sees) in your `~/.profile`.

That’s why I think Emacs being one the most important applications used by a user, should also read `~/.profile` automatically. And that’s easily achievable with `$SHELL --login -c 'exec emacs'`, if you’re not starting it from a user session that has already read `~/.profile`.
