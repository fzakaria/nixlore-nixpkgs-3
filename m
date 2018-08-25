From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sat, 25 Aug 2018 17:32:59 +0000
Message-ID: <33686.c415984815@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-415984815
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, the gotchas commit shouldn't affect the outcome since this is strictly something Linux manages.

Seeing the errors every time is... an annoying misfeature of grub; long explanation cut short: every sub-menu has to be re-initialized the same way the main menu has to be, which shows any errors while the main menu doesn't 🤷.

Improvements to do noted in #5829 could help those in the same situation in the future, though won't be part of this PR as they would be orthogonal.

I have dropped the lesser-tested last commit, in case it caused issues wherever else the other state of this PR was tested. [The commit is available as a patch here for testing purposes.](https://gist.github.com/66c8e3d2e0d8a6a321eea593d6c85545) Anyway, AFAICT, the way grub works made most of those changes no-ops.
