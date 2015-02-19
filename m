From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Thu, 19 Feb 2015 04:09:58 +0000
Message-ID: <6390.c74996545@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-74996545
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, this only happens if you invoke GHC on its own which afaik is not really intended behavior because you’re always supposed to be using it in nix-shell. It’s kind of like how npm2nix won’t work on its own because it calls git but doesn’t depend on it, or how you have to use ghcWithPackages to actually get Haskell packages in scope when you’re using GHC.

> On Feb 18, 2015, at 8:07 PM, Eric Seidel notifications@github.com wrote:
> 
> I just ran into this issue today, the problem is that ghc is hardcoded to use the nix-built clang-wrapper, which is patched to not look in /usr/include, but ghc doesn't tell clang where to find math.h.
> 
> As a temporary workaround you can export NIX_CFLAGS_COMPILE="-idirafter /usr/include", but this is very un-nixlike.
> 
> @peti @copumpkin I think the long-term solution is to add darwin.libsystem as a propagatedBuildInput (and perhaps propagatedUserEnvPkg?) to ghc.
> 
> —
> Reply to this email directly or view it on GitHub.
