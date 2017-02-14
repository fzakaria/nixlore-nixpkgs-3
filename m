From: "Dridus" <Dridus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QuickCheck unable to build due to missing semigroups dependency
Date: Tue, 14 Feb 2017 21:01:00 +0000
Message-ID: <22802.c279834427@nixpkgs.nixlore.dev>
In-Reply-To: <22802@nixpkgs.nixlore.dev>
References: <22802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22802#issuecomment-279834427
X-GitHub-Login: Dridus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley the jailbreak won't work because QuickCheck's nix expression doesn't depend on semigroups at all, so jailbreaking the version bounds won't help.

looking into QuickCheck's cabal it seems this is a proper behavior as it should only depend on semigroups for GHC < 8.0:

https://github.com/nick8325/quickcheck/blob/master/QuickCheck.cabal#L137

but nixpkgs overall now depends on ghc 8.0.2. Are you overriding your GHC version perhaps? If so you might need to explicitly override QuickCheck.
