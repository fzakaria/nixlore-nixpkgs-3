From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document use of Haskell packages in Nix(OS)
Date: Wed, 14 Jan 2015 11:20:35 +0000
Message-ID: <4941.c69902616@nixpkgs.nixlore.dev>
In-Reply-To: <4941@nixpkgs.nixlore.dev>
References: <4941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4941#issuecomment-69902616
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles, I like your idea of running only `cabal configure` in the `nix-shell` environment. This works really well, and recent versions of `haskell-mode` handle this nicely in Emacs, too!

One thing that _might_ not work is running `cabal test`. The `nix-shell` environment sets the environment variable `$NIX_GHC_LIBDIR` properly, and this allows tools like `doctest` to find the 3rd-party libraries that exist in this environment. Outside of the `nix-shell` environment, this might not work. This issue will affect only a fraction of the existing test suites, but I suppose it's good to know that this _might_ happen.
