From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use GHC 7.10.1-RC2 with xmonad (or any environment)
Date: Wed, 28 Jan 2015 22:23:14 +0000
Message-ID: <6015.c71929443@nixpkgs.nixlore.dev>
In-Reply-To: <6015@nixpkgs.nixlore.dev>
References: <6015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6015#issuecomment-71929443
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, I tried the steps listed and a few more things. However, I still cannot get any environments to build. It keeps giving the same error.

This is what I tried:

1st attempt
- I used 'ls /nix/store/*ghc-7.10*' to get every ghc 7.10.1 path from the store(I found 2)
- I used nix-store --delete to delete both of the store paths and a few other paths as well
- Rebuild, note that build cache is grabbed this time

2nd attempt
- delete the 2 ghc 7.10 store paths using the above steps again
- Rebuild, pass option 'use-binary-caches false'

3rd attempt
- Uninstall current GHC 7.8.4 environment from user, remove all traces of haskell and xmonad from configuration.nix, rebuild
- Reboot and run 'sudo nix-collect-garbage -d'
- Verify that /nix/store is empty of Haskell packages via 'ls /nix/store/*haskell* && ls /nix/store/*ghc*' (it was empty)
- Rebuild, noting that build cache is grabbed again

4th attempt
- Same as 3rd attempt except passed option 'use-binary-caches false'

I'm not sure if this is still the problem described, so I'll reopen this issue just to be safe.
