From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Tue, 21 Oct 2014 20:52:49 +0000
Message-ID: <2689.c59996837@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-59996837
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, @edolstra and @rbvermaa are the only ones with shell accounts on the Hydra build farm, and they haven't had a chance to investigate this issue for the last 6 months, so I guess it's unreasonable to expect that they'll figure this out any time soon now. Someone else has to do it, preferably someone with access to a Mac. The great mystery is how an ancient Haddock binary ends up in the ghc closure instead of the one that was just built. IMHO, you don't necessarily need low-level access to Hydra to investigate this issue. Maybe a thorough reading of the Hydra build log does the trick? Maybe someone manages to reproduce this phenomenon locally and figures out a fix? I don't know. All I do know is that the current approach of complaining about the situation without actually doing anything about it doesn't seem to work.
