From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build statically linked Haskell binaries?
Date: Wed, 18 Mar 2015 13:12:01 +0000
Message-ID: <6855.c82963933@nixpkgs.nixlore.dev>
In-Reply-To: <6855@nixpkgs.nixlore.dev>
References: <6855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6855#issuecomment-82963933
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti thanks for the detailed (and enlightening) response! One note I wanted to make: 

I was able to hop into a `nix-shell` with `haskellPackages.cabalInstall` on my `PATH` and successfully built a static executable by running `cabal build`. I don't think this contradicts anything you wrote, but I was surprised that `nix-build` wasn't reproducing the same behaviour of `cabal build` with respect to this. This could be because of some side-effects happening (perhaps some settings in `~/.cabal`? I did blow that directory away and experienced the same).

Thanks again for your notes.

PS - the fact that Nix provides some safe reproducibility and because we can make a `shell.nix`, all bug reports should have reproducible test cases ;) Although, it is a bit of work hehe :)
