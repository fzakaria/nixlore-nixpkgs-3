From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/confinement: add i18n glibcLocales to confined services
Date: Sun, 10 May 2020 17:22:31 +0000
Message-ID: <87484.c626360779@nixpkgs.nixlore.dev>
In-Reply-To: <87484@nixpkgs.nixlore.dev>
References: <87484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87484#issuecomment-626360779
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * I was mislead by `options.confinement.packages` which has a default value that does not seem to do anything!? So had to modify the list of packages by default built from service's exec lines, which means mkForce won't be as easy to use as you suggest. I would prefer some dynamic check that detects if pkgs.glibcLocales is included and also add i18n's glibcLocales if that is the case -- what do you think?

Actually you're right, the packages option definition already is prepopulated by the exec options, so `mkForce` unfortunately won't do it either.

> I'll let you close as you see fit :/ Thanks for the feedback and playing rubberduck.

Mhm, I think actually accomodating for both variants is probably not going to work without some hackery or adding an new dedicated option, or even add another mode besides `chroot-only` and `full-apivfs`.

I'll close this for now, feel free to reopen if either there is a compelling reason (like having locales in the chroot being very common) to add complexity or you've found a better way.
