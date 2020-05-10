From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/confinement: add i18n glibcLocales to confined services
Date: Sun, 10 May 2020 13:51:56 +0000
Message-ID: <87484.c626331417@nixpkgs.nixlore.dev>
In-Reply-To: <87484@nixpkgs.nixlore.dev>
References: <87484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87484#issuecomment-626331417
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was mislead by options.confinement.packages which has a default value that does not seem to do anything!? So had to modify the list of packages by default built from service's exec lines, which means mkForce won't be as easy to use as you suggest. I would prefer some dynamic check that detects if pkgs.glibcLocales is included and also add i18n's glibcLocales if that is the case -- what do you think?

Hmm I've got to take that back as well, I don't know why I was so sure some locales were included. I'm happy to drop this PR then, my basis for it really was that since there are locales we might want to add the normal ones, but I don't see locales in any of my chroot except postgres that I manually adjusted for it.

I'll let you close as you see fit :/ Thanks for the feedback and playing rubberduck.
