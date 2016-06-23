From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Thu, 23 Jun 2016 18:00:45 +0000
Message-ID: <16356.c228131684@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-228131684
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @michalrus, I checked your dotfiles. Which environment variables would you need in emacs which aren't better set through environment.variables?

@rvl, _all_ enviroment vars are better set in `environment.variables`, that’s for sure. =) But, unfortunately, I’m also using these dotfiles on other systems. Hmm. Possibly `CHROMIUM_USER_FLAGS`, if Chromium was my default browser and I happened to launch it from Emacs. But that’s a silly example. Hmm, maybe `DEBFULLNAME`, if I happened to be creating a Debian package. Or my custom `WINELOADER` if I ran some Wine-powered program from Emacs. But these are silly examples, aren’t they? Well, if I set these in `environment.variables` I’d have to track two places for any changes (to have these vars on other non-NixOS systems), I think that’s what my… intuition was about.

Generally, when launching Emacs in a graphical evironment—emacsclient really, with Emacs daemon running in the background, but that’s just optimization details—I would assume that my custom variables that I carefully, over the years, put into my `~/.profile` or similar would be visible there…

But this assumption may be completely wrong. I’m not so sure anymore… and I don’t really like the idea of environment variables, as these are global.

---

> @michalrus thanks for your patch. Could you please add a unit test just like the existing one does?

@DamienCassou, thank you, too, for considering it, but right now I don’t know if we should do this (details above)… Do you want to do this? Is this a valid idea after all? Hmmm.

And if it is, possibly, it shouldn’t be local to just Emacs, right? There are other `systemd --user` services out there.
