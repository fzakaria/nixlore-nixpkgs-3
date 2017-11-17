From: "GallagherCommaJack" <GallagherCommaJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ckb: currently broken due to recent Qt5 changes
Date: Fri, 17 Nov 2017 03:39:41 +0000
Message-ID: <30519.c345136778@nixpkgs.nixlore.dev>
In-Reply-To: <30519@nixpkgs.nixlore.dev>
References: <30519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30519#issuecomment-345136778
X-GitHub-Login: GallagherCommaJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly enough, I've got it working if I try to launch it from `sudo su`.
If I run `sudo su`, then `nvim-qt` (another command having the same issue), it opens.
If I run the same binary from my user account, it can't find `xcb`.

Removing user environment from the path also worked. So I guess that's the issue.

Is there a way to figure out what package is causing the issue?
EDIT: by trial and error, turns out I had installed Calibre as a user, which had pulled in QT and messed everything up.
Is there any reasonable way to install a QT application as a user and have it use root's QT? I guess I can just `sudo nix-env -iA`, but that feels dirty.
