From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to test packages automatically
Date: Sat, 09 Nov 2019 00:51:07 +0000
Message-ID: <73076.c552046457@nixpkgs.nixlore.dev>
In-Reply-To: <73076@nixpkgs.nixlore.dev>
References: <73076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73076#issuecomment-552046457
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar commented in https://github.com/NixOS/nixpkgs/issues/27604#issuecomment-552021623

> @davidak IMHO checkPhase is not a good place since it cannot be run independently of the package build. Tweaking the test would mean rebuilding the whole package, and so would disabling flaky test.
> 
> Me and @worldofpeace are adding new nixos tests to `passthru.tests` (example). r-ryantm runs derivations listed in that attribute (ryantm/nixpkgs-update#118) and ofborg might do that as well (NixOS/ofborg#410).
> 
> I think using `runCommand` in there might also work nicely.

So this looks like the way to go for now!
