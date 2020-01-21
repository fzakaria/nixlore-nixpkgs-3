From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Jan 2020 18:16:28 +0000
Message-ID: <76653.c576810802@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-576810802
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > I don't think patching agda is a good idea. Will this feature be released in 2.6.1.0?
> We could always patch the PATH in the makeWrapper script so that the correct ghc is always found.

Yes, I expect this feature will be released in the next version of Agda, and if not the very next version then some future version.  I pulled it from Agda's master branch.

See [dyre-nix.patch](https://github.com/alexarice/nixpkgs/blob/agda-rework/pkgs/development/haskell-modules/patches/dyre-nix.patch) or [xmonad-nix.patch](https://github.com/alexarice/nixpkgs/blob/agda-rework/pkgs/development/haskell-modules/patches/xmonad-nix.patch) for examples of how other packages that `runProcess "ghc"` are handled in Nix -- they're patched to not do that.  In Agda, we have the good fortune that the Agda folks implemented this upstream (yay!).  I'd prefer to use upstream's mechanism even if it means we have to temporarily borrow the feature from the future.  I prefer flags to setting environment variables in wrappers in general because flags aren't [surprisingly](https://en.wikipedia.org/wiki/Principle_of_least_astonishment) inherited by child processes.


> If we are to implement this, I would suggest letting agda packages have haskell dependencies so that it is more configurable. I don't believe there is anything special about the ieee package apart from the standard library using it.

Yeah, I see now that Agda has a Haskell [FFI](https://agda.readthedocs.io/en/v2.6.0.1/language/foreign-function-interface.html) and so Agda packages might depend upon Haskell packages.  But IEEE is a dependency of the [`.hs` files `agda -c` generates](https://github.com/agda/agda/blob/d44fc042f180e2c2b8e037f2604aa7ec741fa84f/src/data/MAlonzo/src/MAlonzo/RTE.hs#L9) independent of whether or not `standard-library` is used, and I do not see the string "ieee" anywhere in https://github.com/agda/agda-stdlib .

While I agree that the Agda builder ought to allow Haskell dependencies to be plumed through, I don't want to try to implement that plumbing without an example package that actually uses it.  I wouldn't know if I implemented it correctly, and there would be nothing to keep future refactorings from breaking it.
