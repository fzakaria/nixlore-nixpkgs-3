From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Sun, 21 Jul 2019 03:24:43 +0000
Message-ID: <49206.c513516031@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-513516031
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jdevoto I don't think the underlying problem has been solved here yet.

However, as a workaround, I'm running `stack` in an fhsuserenv:

https://github.com/cdepillabout/termonad/blob/144b103c178c59e715812e1535c6503c457fd768/.nix-helpers/stack-fhs-env.nix

You should be able to use this like the following:

```console
$ nix-shell ./stack-fhs-env.nix
$ stack build  # this is within the nix-shell
```

Or, just directly using `cabal new-build` like normal (instead of `stack` in an fhsuserenv) should work as well.

Also, since you're not actually on NixOS, one possibility is just to install the GTK libraries with your system package manager, and not involve `nix` at all.
