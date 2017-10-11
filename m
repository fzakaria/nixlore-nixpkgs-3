From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox: Cannot load kernel modules
Date: Wed, 11 Oct 2017 17:18:53 +0000
Message-ID: <30316.c335882902@nixpkgs.nixlore.dev>
In-Reply-To: <30316@nixpkgs.nixlore.dev>
References: <30316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30316#issuecomment-335882902
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking of a variant of `linuxPackagesFor` that also takes a seed parameter which it then uses to instantiate the package set. In that scenario you don't need to keep the seed around, as it were, though I suppose there's really no harm in putting the seed in the Nix store (packages using the seed will be in there anyway, leaking those would be equivalent to leaking the seed, as far as I can tell, though I've not really thought this through ...). 

For now I think disabling randstruct is the way to go, I also don't think you need to do a ton of testing for this, checking that `configfile` still builds & looks okay *should* suffice.
