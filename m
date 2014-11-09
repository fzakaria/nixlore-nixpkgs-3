From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-taffybar-ghc7.8.3-0.3.0-shared broken with glib-0.13.0.1
Date: Sun, 09 Nov 2014 21:52:39 +0000
Message-ID: <3556.c62321498@nixpkgs.nixlore.dev>
In-Reply-To: <3556@nixpkgs.nixlore.dev>
References: <3556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3556#issuecomment-62321498
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Fair enough. The bug does require context which got lost over time. I was hoping that whoever did the bump (of glib to 0.13) would know how to fix this. I would have provided a suggestion if I knew what to do exactly. My unstated assumption was that the default reaction to breakage would be rollback (followed by investigation of the issue by people who understand more than (my observation that is) "stuff broke").

Nobody expects the nixpkgs maintainers to fix the software they distribute. The software-bug is real and was reported to the developer. However, there is also a "distribution-bug", which is the one this github issue is about. The bug is "pieces of software were updated to a non-working version". That is something distributors are responsible for, I believe.

The "distribution side" fix would have been, I think, to restrict build inputs to a maximum version (e.g. glib<0.13).
