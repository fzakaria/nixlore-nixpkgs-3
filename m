From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/confinement: add i18n glibcLocales to confined services
Date: Sun, 10 May 2020 13:18:17 +0000
Message-ID: <87484.c626326825@nixpkgs.nixlore.dev>
In-Reply-To: <87484@nixpkgs.nixlore.dev>
References: <87484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87484#issuecomment-626326825
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so force pushed an update.
 - I take it back, pkgs.glibcLocales doesn't seem to be pulled in by default, but it does get pulled instead of config.i18n.glibcLocales if a package uses it. Maybe remapping if it's found would make more sense instead?
 - I was mislead by `options.confinement.packages` which has a default value that does not seem to do anything!? So had to modify the list of packages by default built from service's exec lines, which means mkForce won't be as easy to use as you suggest. I would prefer some dynamic check that detects if pkgs.glibcLocales is included and also add i18n's glibcLocales if that is the case -- what do you think?
