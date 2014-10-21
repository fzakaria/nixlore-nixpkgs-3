From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Tue, 21 Oct 2014 22:39:19 +0000
Message-ID: <2689.c60010525@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60010525
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have exact commands. What I would probably do is first try to get myself a broken GHC off Hydra then
1. run `--version` on the Haddock binary in the GHC directory so we know we're sane
2. Hook into cabal: notably see what version we get in `reportProgram` function BEFORE and after pretty-printing. I see some code handling '0' in pretty-pringing there but that hasn't changed since 2008 so I don't think that will be a problem
3. Chase up all the way to `knownPrograms` to see what is actually used. If `0.14.0` comes up, chase it up again, look for calls for `addKnownPrograms`

I guess one should check out the GHC commit and peek at the Cabal tree at that point. One would suspect. Perhaps a combination of `Data.Version.showVersion`(in Haddock) and `haddockProgram` (in Cabal) screws up.

My guess is that the GHC binary shipped with a bugged version of Cabal (it is not unconceivable) which messes up the versions somewhere so when OSX users delete the broken Hydra and build locally instead, they end up with a non-broken cabal and everything works. If step 1 yields expected number, blame cabal. If it doesn't, either blame cabal again becaus it probably screwed up generating the version…

Also, I just realised we in Haddock have nowadays snippets like these

```
#ifdef IN_GHC_TREE
import Paths_haddock ( version )
#else
import Paths_haddock_api ( version )
#endif
import Data.Version  ( showVersion )
```

which makes me think that perhaps the GHC snapshot caught it at a bad time. We have to hear from someone who can run `--version` on the in-tree Haddock first, then we can go from there.

EDIT: Seems the 7.8.2 snapshot was after all this haddock_api stuff so that is unlikely to be the culprit.

EDIT2: wouldn't it be lame if it was interleaving output when cabal calls --version?
