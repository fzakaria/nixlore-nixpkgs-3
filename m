From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build on latest master if compiled with a AMD EPYC 7401P CPU
Date: Mon, 06 Apr 2020 19:16:17 +0000
Message-ID: <84283.c609985452@nixpkgs.nixlore.dev>
In-Reply-To: <84283@nixpkgs.nixlore.dev>
References: <84283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84283#issuecomment-609985452
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've ran `creduce` on an example crashing file and got it down to a reasonable 1216 bytes of .. bytes, though i'm not entirely sure how much of this is necessary to reproduce it, as it's not 100% reliable. https://gist.github.com/puckipedia/31f2cb955274a173dddc6817cb91ba71 contains both the reduced test-case and the command i used to reproduce it (in blank environment). It takes a few tries, but eventually crashes with `free(): invalid pointer`
