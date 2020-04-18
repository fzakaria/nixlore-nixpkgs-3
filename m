From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace Bazaar with Breezy
Date: Sat, 18 Apr 2020 07:08:08 +0000
Message-ID: <80740.c615646701@nixpkgs.nixlore.dev>
In-Reply-To: <80740@nixpkgs.nixlore.dev>
References: <80740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80740#issuecomment-615646701
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jelmer, thank you for dropping by!

> The launchpadlib dependency is only necessary for extra integration with Launchpad, i.e. the lp: URLs; it may make sense to disable it by default.

I guessed so but I couldn't disable the dependency somehow, I don't remembed exactly because it was a while ago. I'll have to try again.

> I tried to reproduce the issue in #80740 (comment), but I'm having trouble doing so with the current 3.1 and 3.0 branches of Breezy on Debian with both Python 3.7 and Python 3.8.

The exact command that `nix-prefetch-bzr` is issueing before failing, in my case at least, is this one:
```
bzr export brz-export https://code.launchpad.net/~fourmond/pmount/main
```
The traceback is the one I pasted in before. Python is 3.7.7 and breezy is 3.0.2.
