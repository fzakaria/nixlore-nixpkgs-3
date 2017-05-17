From: "devrandomguy" <devrandomguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Wed, 17 May 2017 06:46:32 +0000
Message-ID: <14472.c302001056@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-302001056
X-GitHub-Login: devrandomguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't suppose someone could point me to a package, that would serve as a good example of how manpages should currently be distributed by all Nix packages? Neither the user manual nor the package maintainer's manual cover man pages.

Right now, I am figuring out how to get my host system's man-db to index the tmux manpage, after a `nix-env -i tmux`. `mandb` searches for pages in `$HOME/.nix-profile/share/man`, presumably it discovers this based on the `$HOME/.nix-profile/bin` in `$PATH`. However, it seems that the only packages that place any manpages here, are the actual Nix tools themselves. Should all packages symlink their manpages from `$HOME/.nix-profile/share/man`, during install, and then call `mandb`?

Or, as a user, should I install Nix's `man-db` package, and use that instead of the host system's mandb?
