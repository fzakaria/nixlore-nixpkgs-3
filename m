From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad-with-packages broken by enableSeparateDocOutput
Date: Tue, 08 Aug 2017 13:16:08 +0000
Message-ID: <27982.c320952573@nixpkgs.nixlore.dev>
In-Reply-To: <27982@nixpkgs.nixlore.dev>
References: <27982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27982#issuecomment-320952573
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is to put the `haskellPackages` man pages in their own output. Doing so will ensure that the output of the man pages does not change if haddock is turned on or off; [the default value for `enableSeparateDocOutput` is `doHaddock`](https://github.com/NixOS/nixpkgs/blob/740d76371e6c1c76bae4801fc5b736a796c1ebbe/pkgs/development/haskell-modules/generic-builder.nix#L57). If I am not mistaken, this would entail adding an `enableSeparateManOutput` flag for packages with a man page, and replicate some of the logic for `enableSeparateDocOutput`.

Once this is done, we can create the `doc` and `man` output for `ghcWithPackages` if at least one of the packages (including `ghc` itself) has a `doc or `man` output.

From there, `wrapper.nix` could use the default output to find `xmonad`, `ghc`, and `xmessages`, and the `man` output to find the `xmonad` man page.
