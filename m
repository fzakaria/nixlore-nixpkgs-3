From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Mon, 18 May 2020 14:18:44 +0000
Message-ID: <88023.c630213278@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-630213278
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I am not a fan of `nix-env` but it seems this feature is also not going away with newer versions of the [nix cli](https://github.com/NixOS/nix/issues/3579) so we need to keep the `-unstable-` part to not confuse `nix-env` when upgrading.

I was kind of hoping the new `nix profile` stuff would at least have less of this kind of magic and fragility of `nix-env(1)`, but I haven't played with it yet... I guess it still uses the same logic for versioning/upgrades?

To me, including `-unstable` in the `pname` seems to defeat the point of having a `pname` at all. I'd prefer the version to actually be the version and treat `parseDrvName` as the thing with the issue. But the inconsistency with the rest of the ecosystem is unfortunate...
