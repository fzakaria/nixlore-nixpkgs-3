From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Sun, 05 Aug 2018 20:08:22 +0000
Message-ID: <41189.c410544521@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-410544521
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started to create a package out of this (thanks for the great starting point @b333z ):
https://gist.github.com/phryneas/641ed9a316ff5166a30128575217dd0a

So far, I can log in and share, but my other PC can't join the session. Not sure if that is a problem with the extension or my network though. (The extension wants to write to it's directory and of course that's read-only)
So, if someone wants to experiment with it and has some ideas on how to make it work better, I'd be happy about feedback :)

To use it, install it into your user profile and symlink `~/.nix-profile/share/vscode/extensions/ms-vsliveshare.vsliveshare/` into your `~/.vscode/extensions` folder.

Be warned though: I've moved a few paths where the extension would store data to /tmp - for now.
