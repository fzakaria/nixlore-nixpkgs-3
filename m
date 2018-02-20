From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixnote2: init at 2.0.2
Date: Tue, 20 Feb 2018 12:57:22 +0000
Message-ID: <35217.c366969280@nixpkgs.nixlore.dev>
In-Reply-To: <35217@nixpkgs.nixlore.dev>
References: <35217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35217#issuecomment-366969280
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for iterating on this, sorry for all the one-at-a-time comments!

This builds and seems to work at a glance, although I don't have an evernote account.  (Yet? This app does look neat....)

Poking a bit it seems upstream's install rule leaves a lot to be desired:

* The ".desktop" refers to an icon that isn't installed (would be in `/share/pixmaps/nixnote2.png`)
* The "about" page says __VERSION__ instead of the right version
* Themes are not available, presumably we need to copy over theme.ini?
* (only mention because I see this in the script below) man page not installed

In particular there are various scripts for installation and packaging, this one for example seems to have steps to address each of the above and a number of other things that may or may not be needed/useful:

https://github.com/baumgarr/nixnote2/blob/master/package_scripts/copy_files.sh#L56

Since hunspell is a dep--does spell checking work? Not sure if that's usually automatic or if something more is needed.

Hmm, not sure how to best handle these things reasonably cleanly.  Can you look at this a bit?
If it's too difficult we can do something like copy the most important steps into a postInstall or something...

-------

FWIW, here's what Arch does: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=nixnote2
(which at a glance addresses the theme.ini installation but all of the above issues, although I don't know).

I link it to point out that they're doing something re:plugins and optional webcam support? I wouldn't worry about webcam support unless that was important to you, but thought I'd bring it to your attention in case that's something you would like :).
