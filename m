From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Sun, 08 Sep 2019 21:04:08 +0000
Message-ID: <66277.c529241478@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-529241478
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it easy to avoid building docs instead?

Could not be easier. :-) This line is your friend:

  https://github.com/NixOS/nixpkgs/blob/4179ba049cf1a35bad5e9ae43c01b5c7bffa724e/pkgs/development/compilers/ghc/8.6.5.nix#L62

If that conditional is `true` then both the Haddock documentation and the user manual builds are disabled. Ought to save some compilation time, too.

It might be worthwhile passing `sphinx = null` an aarch64, too, so that the build doesn't depend on the entire documentation generation system (that we don't want to use anyway).

EDIT: Um, it's probably obvious in any case, but just to be sure ... the conditional for cross-compilation does more than just disable the documentation, of course. The part of that snippet that's relevant for our purposes is this one:

https://github.com/NixOS/nixpkgs/blob/4179ba049cf1a35bad5e9ae43c01b5c7bffa724e/pkgs/development/compilers/ghc/8.6.5.nix#L65-L67
