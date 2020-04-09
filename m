From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: KMonad
Date: Thu, 09 Apr 2020 02:14:20 +0000
Message-ID: <84550.c611288901@nixpkgs.nixlore.dev>
In-Reply-To: <84550@nixpkgs.nixlore.dev>
References: <84550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84550#issuecomment-611288901
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evertedsphere The first step here would be packaging KMonad in the Haskell package set.  That way you could install it like `nix-env -iA nixos.haskellPackages.kmonad`.

The easiest way to do this would be to get the maintainer to upload it Hackage.  Nixpkgs (and other Linux distributions) have an automatic way of building and distributing packages that are on Hackage, so if the maintainer just uploads KMonad to Hackage, it will be easier for distros to support it.  (Even better would be if the author is willing to get it in Stackage.)  In fact, you would likely not have to do anything at all for this, because the process is entirely automatic here in nixpkgs.

Once KMonad is available in the Hackage package set, you will need to actually create a NixOS module for it.  Maybe provide an option like `services.kmonad.enable`, and when that is enabled, it sets the kernel modules and udev extra rules that you've discovered.
