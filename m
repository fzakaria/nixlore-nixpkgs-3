From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package tests
Date: Fri, 08 Nov 2019 22:52:36 +0000
Message-ID: <27604.c552021623@nixpkgs.nixlore.dev>
In-Reply-To: <27604@nixpkgs.nixlore.dev>
References: <27604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27604#issuecomment-552021623
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak IMHO `checkPhase` is not a good place since it cannot be run independently of the package build. Tweaking the test would mean rebuilding the whole package, and so would disabling flaky test.

Me and @worldofpeace are adding new nixos tests to `passthru.tests` ([example](https://github.com/NixOS/nixpkgs/blob/3928e7f6b1d597d20bf4bf23a2b633e1a7c061f8/pkgs/development/libraries/flatpak/default.nix#L79-L83)). r-ryantm runs derivations listed in that attribute (https://github.com/ryantm/nixpkgs-update/pull/118) and ofborg might do that as well (https://github.com/NixOS/ofborg/pull/410).

I think using `runCommand` in there might also work nicely.
