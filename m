From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Mon, 27 Feb 2017 00:42:43 +0000
Message-ID: <18315.c282602976@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-282602976
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a Nix expert, so I might be missing something; but as far as I can tell, besides the changes to the prompt that `myEnvFun` performs, the `buildEnv`s I create in my `config.nix` do the same thing:

https://gist.github.com/dhess/2ca7e5e836c52fd0187637a49ace04fb

I can `nix-shell -p shell-env` to get an environment with my shell tools, `nix-env -i haskell-env` to ensure that GHC and friends are always available, or `nix-env -i meta-env` to install the lot.

I can build everything in advance (for occasions when I don't have Internet access, which, as mentioned by others, is often very convenient) just by calling `nix-instantiate`, which I do whenever I update my `nixpkgs` git repo from upstream, along with pushing everything to my own binary cache so that I only have to build the new derivations once, and can re-use them on my other machines.

In fact, by changing just `buildEnv` → `myEnvFun`,  `paths` → `buildInputs`, and `meta-env` → `env-meta` (etc.) in that `confix.nix` file, I was able to trivially swap between the two methods. None of the packages even needed to be re-built. (I ended up switching back to my system because I don't like the changes that `myEnvFun` makes to the environment.)

The only thing I'm unhappy about is this hack:

```
    ## This exposes the locally-defined package to other Nix files,
    ## e.g., default.nix in a git repo which you're using to develop a
    ## Haskell package.
    dhess-ssh-keygen = (my-haskell-packages super.haskell.packages.ghc801).dhess-ssh-keygen;
    fm-assistant = (my-haskell-packages super.haskell.packages.ghc801).fm-assistant;
    hpio = (my-haskell-packages super.haskell.packages.ghc801).hpio;
```

If I don't do that, `nix-env` complains that the `dhess-ssh-keygen` and `fm-assistant` packages that I refer to in my `haskell-core` function aren't defined; and it picks up the `nixpkgs` version of `hpio`, rather than my override. If someone can help me with the Nix-foo required to get rid of that hack, that would be awesome. The reason I define the `haskell-core` function is that I want the same set of Haskell packages for each of the GHC environments that I might build/install. (Using `myEnvFun` had the same issue, so this is not specific to my environment.) The convoluted Haskell package stuff I'm doing at the bottom of the `config.nix` file is my way of removing problematic packages from the master list if particular packages don't work with particular versions of GHC.
